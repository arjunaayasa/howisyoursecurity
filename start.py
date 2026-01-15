#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Simple launcher script for interactive penetration testing
"""

import sys
import os

# Add current directory to path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

try:
    from pentest_tool import main
    
    # Run in interactive mode directly
    sys.argv = [sys.argv[0]]  # Remove any arguments
    main()
    
except KeyboardInterrupt:
    print("\n\nExiting...")
    sys.exit(0)
except Exception as e:
    print(f"\nError: {e}")
    sys.exit(1)
