---
name: 'A regular $G_\delta$ diagonal'
order: 3
status: lean
lean: TopologyByExample.FibrePatches.Carrier.regular
---
## Statement

There are open neighbourhoods $V_n$ of the diagonal of $K$ in $K^2$
such that $\bigcap_n\overline{V_n}$ is the diagonal.

## Proof

Each of $C$ and $Y$ has a countable base. In $Y$ take the union
of the local bases. For each [coordinate](coordinates.md) $f=p,q$
and each pair of basic opens $A,B$ in its target with disjoint
closures, use the open set
$$
K^2\setminus\big(f^{-1}(\overline A)\times f^{-1}(\overline B)\big),
$$
where $f$ is restricted to $K$. This contains the diagonal. Its
closure misses $f^{-1}(A)\times f^{-1}(B)$. Distinct points differ
in some coordinate and that coordinate has a Urysohn target, so
some rectangle of this form contains the given pair. $\blacksquare$
