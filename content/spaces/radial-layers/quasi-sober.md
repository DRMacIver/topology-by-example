---
value: true
status: lean
lean: TopologyByExample.RadialLayers.sober
---
## Proof

Let $C$ be a nonempty irreducible closed subset of $X$. If $C\cap Y$
is dense in $C$, then $C\cap Y$ is irreducible. Indeed, any two
nonempty relatively open sets in $C\cap Y$ lift to nonempty relatively
open sets in $C$. Their intersection in $C$ is nonempty by irreducibility
and meets $Y$ by density. Since [the subspace $Y$](contains-beta-nat.md)
is Hausdorff, $C\cap Y$ is a singleton, whose closure is $C$.

Otherwise choose an open set $U$ meeting $C$ with $C\cap U\cap Y$
empty. Among the triples in $C\cap U$ choose $p=(i,d,\mathcal F)$
with $|\mathcal F|$ least. We show that $(X\setminus C)\cup\{p\}$
is open. It suffices to check the [openness conditions](index.md)
at $p$. For a finite family the required points of $Y$ lie in $U$
and hence outside $C$. For an infinite family the required initial
segments eventually give triples in $U$. They have strictly smaller
cardinality than $\mathcal F$, so those triples lie outside $C$ too.

Thus $\{p\}$ is open in $C$. By irreducibility every nonempty open
subset of $C$ meets $\{p\}$, so $p$ is a generic point of $C$.
$\blacksquare$
