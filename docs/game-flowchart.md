# Bank Vault Escape - Game Flowchart

```mermaid
flowchart TD
    A([Start Game]) --> B[Display Game Header]
    B --> C[Login Screen]
    C --> D{Select Option}

    D -->|Sign Up| E[Create New Account]
    E --> C

    D -->|Login| F{Validate Credentials}
    F -->|Invalid| C
    F -->|Valid| G[Main Menu]

    G --> H{Select Option}
    H -->|Start Game| I[Room 1: Bank Security Room]
    H -->|Instructions| J[Display Instructions]
    J --> G
    H -->|Exit| K([Exit Game])

    I --> L[Search and Collect Clues]
    L --> M[Room 2: Main Bank Vault]
    M --> N[Solve Puzzles and Find Items]
    N --> O{Vault Unlocked?}

    O -->|No| M
    O -->|Yes| P[Victory Screen]
    P --> Q([End Game])
```

