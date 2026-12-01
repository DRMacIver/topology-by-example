---
name: An unbounded continuous real function
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.unbounded_map
---
## Statement

There is a continuous map $g:X_\omega\to\mathbb R$ whose range contains every natural number.

## Proof

Choose countably many distinct row indices $r_n$ and a countable column set $C$ containing $0$, invariant in both directions under successor and $e$. Such a set is obtained by closing $\{0\}$ under these injections and their chosen inverse functions.

On the initial space set $f(a_{r_n\beta})=n$ for $\beta\in C$, and set $f=0$ everywhere else. Its support lies in a countable set of isolated cells. That set is closed in the Hausdorff P-space $E_0$, so the function is locally constant at every point and therefore continuous. Invariance makes its values agree at every attachment pair.

Extend $f$ constantly over each new copy, using the common value of its endpoints. Every later selected pair lies in a copy on which the current function is constant, so the extension continues through all stages. The compatible functions descend continuously to the quotient limit and retain every value $n$ at the initial cells $a_{r_n0}$. $\blacksquare$
