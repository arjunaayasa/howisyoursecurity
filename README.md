# HowIsYourSecurity?

A comprehensive web penetration testing tool for security assessment and vulnerability scanning. This tool helps you identify potential security issues in web applications through automated scanning and AI-powered analysis.

## Features

- **HTTP Headers Analysis** - Check for missing or misconfigured security headers
- **SSL/TLS Configuration Check** - Verify SSL/TLS certificate and cipher settings
- **Subdomain Discovery** - Find accessible subdomains using DNS enumeration
- **Directory/File Scanning** - Discover hidden directories and files
- **Open Port Detection** - Identify open ports on the target server
- **Vulnerability Scanning** - Test for common web vulnerabilities (SQLi, XSS, etc.)
- **Information Disclosure Check** - Detect sensitive information leaks
- **Technology Identification** - Identify frameworks, languages, and databases used
- **AI-Powered Analysis** - Get intelligent security insights using AI (optional)

## Screenshot

![Application Screenshot](https://gcdnb.pbrd.co/images/kDp9WWljUekO.png?o=1)

## Installation

### Prerequisites

- Python 3.7 or higher
- pip (Python package manager)

### Step 1: Clone or Download the Project

```bash
cd penetration
```

### Step 2: Create a Virtual Environment (Recommended)

```bash
# On Windows
python -m venv venv

# On Linux/Mac
python3 -m venv venv
```

### Step 3: Activate the Virtual Environment

```bash
# On Windows
venv\Scripts\activate

# On Linux/Mac
source venv/bin/activate
```

### Step 4: Install Dependencies

```bash
pip install -r requirements.txt
```

The required packages are:
- `requests` - HTTP library for making requests
- `colorama` - Cross-platform colored terminal text
- `python-dotenv` - Load environment variables from .env file

### Step 5: Configure Environment Variables (Required for AI Analysis)

For AI analysis functionality, you need to configure your OpenRouter API key:

1. Copy the example environment file:
```bash
cp .env.example .env
```

2. Edit the `.env` file and add your OpenRouter API key:
```env
OPENROUTER_API_KEY=your_api_key_here
```

3. Get your API key from [OpenRouter](https://openrouter.ai/keys)

**Note:** The `.env` file is included in `.gitignore` to protect your API key. Never commit your `.env` file to version control.

## Usage

### Interactive Mode

Run the tool in interactive mode for a user-friendly menu-driven experience:

```bash
python start.py
```

Or directly:

```bash
python pentest_tool.py
```

Follow the on-screen prompts to:
1. Enter your target URL
2. Select the type of scan you want to perform
3. Optionally save results to a file

### Command Line Mode

For automation and scripting, use command line arguments:

#### Full Security Scan

```bash
python pentest_tool.py -u https://example.com --full
```

#### Full Scan with AI Analysis

```bash
python pentest_tool.py -u https://example.com --full --ai
```

#### Specific Scans

```bash
# HTTP Headers only
python pentest_tool.py -u https://example.com --headers

# SSL/TLS check only
python pentest_tool.py -u https://example.com --ssl

# Subdomain discovery only
python pentest_tool.py -u https://example.com --subdomains

# Directory scanning only
python pentest_tool.py -u https://example.com --dirs

# Port scanning only
python pentest_tool.py -u https://example.com --ports

# Vulnerability scanning only
python pentest_tool.py -u https://example.com --vuln

# Information disclosure check only
python pentest_tool.py -u https://example.com --info

# Technology identification only
python pentest_tool.py -u https://example.com --tech
```

#### Multiple Scans

```bash
python pentest_tool.py -u https://example.com --headers --ssl --tech
```

#### Save Results to File

```bash
python pentest_tool.py -u https://example.com --full --ai -o report.json
```

#### Custom Wordlists

```bash
python pentest_tool.py -u https://example.com --subdomains --subdomain-wordlist wordlists/subdomains.txt
python pentest_tool.py -u https://example.com --dirs --dir-wordlist wordlists/directories.txt
```

#### Custom Timeout

```bash
python pentest_tool.py -u https://example.com --full -t 15
```

### Command Line Arguments

| Argument | Description |
|----------|-------------|
| `-u, --url` | Target URL (required) |
| `-t, --timeout` | Request timeout in seconds (default: 10) |
| `-o, --output` | Output JSON report file |
| `--full` | Run full security scan |
| `--ai` | Enable AI analysis after scan |
| `--headers` | Analyze HTTP headers |
| `--ssl` | Check SSL/TLS configuration |
| `--subdomains` | Discover subdomains |
| `--dirs` | Scan directories and files |
| `--ports` | Check open ports |
| `--vuln` | Scan for vulnerabilities |
| `--info` | Check information disclosure |
| `--tech` | Identify technologies |
| `--subdomain-wordlist` | Custom subdomain wordlist file |
| `--dir-wordlist` | Custom directory wordlist file |

### Batch Files (Windows)

For Windows users, convenient batch files are provided:

- `run_interactive.bat` - Run in interactive mode
- `run_pentest.bat` - Run with a target URL (edit the file to change the target)
- `run_simple.bat` - Simple full scan example

## Output

The tool provides:
- Real-time progress updates during scanning
- Color-coded results for easy reading
- Detailed findings for each scan type
- Optional JSON report file export
- AI-powered security analysis and recommendations

## Wordlists

The tool includes default wordlists for subdomain and directory scanning:
- `wordlists/subdomains.txt` - Common subdomain names
- `wordlists/directories.txt` - Common directory and file paths

You can create your own custom wordlists and use them with the `--subdomain-wordlist` and `--dir-wordlist` arguments.

## AI Analysis

The AI analysis feature uses the Trinity Mini model via OpenRouter API to provide:
- Overall security assessment
- Key vulnerabilities and severity
- Immediate remediation steps
- Best practices recommendations
- Risk assessment score

**Setup:**
1. Get your API key from [OpenRouter](https://openrouter.ai/keys)
2. Configure it in the `.env` file (see Step 5 in Installation)

To enable AI analysis, use the `--ai` flag with any scan.

## Important Notes

- **Legal Use Only**: Only use this tool on websites you own or have explicit permission to test
- **Educational Purpose**: This tool is designed for educational and security testing purposes
- **No Warranty**: Use at your own risk
- **Manual Verification**: Always verify findings manually before reporting vulnerabilities

## Troubleshooting

### Connection Issues
- Ensure the target URL is accessible
- Check your internet connection
- Try increasing the timeout with `-t` argument

### Color Display Issues
- Colors are automatically disabled in non-terminal environments
- Set `NO_COLOR` environment variable to disable colors

### AI Analysis Fails
- Check your internet connection
- AI analysis may timeout on slow connections
- The tool will continue without AI if it fails
- Ensure your `.env` file is configured with a valid OpenRouter API key
- Verify the API key is not expired or invalid

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## Disclaimer

This tool is intended for authorized security testing only. Unauthorized use of this tool against systems you do not own or have permission to test is illegal. The authors are not responsible for any misuse of this tool.
