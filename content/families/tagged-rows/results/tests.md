---
name: 'One countable test for a continuous map'
order: 10
status: lean
lean: TopologyByExample.TaggedRows.Data.tested
---
## Statement

For every continuous $f:G\to Y$ with $Y$ first countable and
$T_1$, some countable test $K$ determines $f$. Thus $f(x)=f(y)$
whenever $x\cap K=y\cap K$.

## Proof

*Away from the exceptional tags.* Take $b,H$ from the
[exceptional tag result](exceptions.md). When both tag sets
avoid $H$, agreement on the [test for $L_b$](stabilisation.md)
suffices. Indeed, the cuts $p_b(x)$ and $p_b(y)$ still agree
there, and cutting preserves both values.

*Removing the exceptions.* For each finite $T\subseteq D$
let $z_T$ be the sum of the full tagged rows in $T$.
Apply the first step to $x\mapsto f(z_T+x)$, obtaining
$H_T$ and a test $K_T$. Build a countable $S\subseteq D$
containing $H_T$ for every finite $T\subseteq S$.
Start with the empty set, add the sets $H_T$ for all finite
subsets of the current set, and take the union after countably
many steps. Each finite subset of the union occurs at some
stage.

Test all tags in $S$ and all the $K_T$ for finite $T\subseteq S$.
For $x,y$ agreeing on these tests take
$T=T(x)\cap S=T(y)\cap S$. Translation by $z_T$ removes all
their tags in $S$ and preserves agreement on $K_T$.
The first step applied to the translated function gives
$f(x)=f(y)$ since $z_T+z_T=0$. $\blacksquare$
