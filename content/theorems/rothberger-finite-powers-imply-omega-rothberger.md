---
name: Rothberger finite powers give ω-Rothberger selection
kind: general
concerns:
  properties: [rothberger, omega-rothberger]
  operators: [product]
status: lean
lean: TopologyByExample.LuzinBoolean.omegaRothberger_of_powers
references:
  - {source: just-miller-scheepers-szeptycki-1995, locator: "Theorem 3.8"}
---
## Statement

If $X^n$ is [Rothberger](../properties/rothberger.md) for every
$n\in\mathbb N$, then $X$ is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Split the sequence of $\omega$-covers into infinitely many infinite blocks.
In block $n$, replace each cover $\mathcal U$ by the open cover
$\{U^n:U\in\mathcal U\}$ of $X^n$. Each tuple is covered since its
coordinates form a finite set. Apply Rothberger selection in $X^n$ and
use the corresponding original sets in this block. Every $n$-element
subset of $X$ is contained in a single one of these choices by considering
an enumeration of it. Thus the full sequence of choices forms an
$\omega$-cover. $\blacksquare$
