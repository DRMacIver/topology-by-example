---
name: 'Under CH, a Luzin subgroup of Baire space whose pairs code every point'
kind: general
concerns:
  properties: [baire, countable-extent, omega-menger, projectively-menger]
axioms: [ch]
status: lean
lean: TopologyByExample.NodecOrbit.exists_good
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Give
[Baire space](../spaces/baire-space/index.md) $P=\mathbb N^{\mathbb N}$
the group operation $\oplus$ of coordinatewise bitwise exclusive or.
Write $C:P^2\to P$ for the [pair code](boolean-pair-code.md) and $T$ for
the left shift, $Tx(n)=x(n+1)$. There is a subgroup $S\subseteq P$ such that

* $S$ contains every eventually zero sequence,
* $S$ is a Luzin set, meaning it is uncountable and meets each
  meagre set countably,
* $C(S\times S)=P$, and
* uncountably many $x\in S$ have $Tx\in S$.

## Proof

The countable base gives at most continuum many closed sets.
List the closed nowhere dense sets as $F_\alpha$ and all points of $P$
as $f_\alpha$ for $\alpha<\omega_1$, allowing repetitions. Start
with the countable subgroup of eventually zero sequences. At each
stage let $H$ be the union of that subgroup and all earlier
subgroups. It is countable. We will extend it while keeping all
new points out of the meagre set
$M=\bigcup_{\beta\leq\alpha} F_\beta$.

Apply the [pair code lemma](boolean-pair-code.md) with $f_\alpha$
and $\bigcup_{h\in H}(h\oplus M)$, again meagre. This gives $x,y$
coding $f_\alpha$ with $x,y,x\oplus y$ outside that union. Adjoin
$x,y$ to $H$. The resulting subgroup $K$ adds only points in the
three corresponding translates of $H$, so every new point misses $M$.

Now use the [shift lemma](shifted-boolean-pairs.md) with the meagre set
$$
H\cup\bigcup_{h\in K}(h\oplus M).
$$
Adjoin the resulting $z,Tz$ to $K$. The same calculation keeps the
new points out of $M$, and $z$ did not occur at any earlier stage.

In the union $S$ all targets have been coded. The fresh points
$z$ witness the last condition and hence uncountability. Each
$F_\beta$ meets $S$ only in the countable group already present
before stage $\beta$. Every meagre set is covered by countably
many such $F_\beta$. $\blacksquare$
