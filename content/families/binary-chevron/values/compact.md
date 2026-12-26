---
property: compact
value: true
status: lean
lean: instance
---
Let $\mathcal U$ be an [ultrafilter](../../../glossary/filter-and-ultrafilter.md)
on the tree. Say a coordinate $i$ is *settled* if a fixed test at $i$
is passed on a member of $\mathcal U$. The bit at $i$ must in particular
be present there.

*Assembling the node.* At each coordinate $\mathcal U$ selects exactly
one of the two bits or a blank. The settled coordinates form an initial
segment. For prefix tests this follows by restriction. For single-bit
tests a present bit forces every earlier bit to be present, so the
ultrafilter selects a bit there too. Let $z$ have this initial segment
as its domain and the selected bits as its values. Each settled test
agrees with $z$ wherever it prescribes a bit, since any two members of
$\mathcal U$ meet.

*Convergence.* If $E(z)\notin\mathcal U$, the strict extensions of $z$
belong to $\mathcal U$. Then $z$ has a first blank $i$. On the strict
extensions the entire prefix below $i$ agrees with $z$ and a bit is
present at $i$. The ultrafilter selects one such bit, settling $i$
even with prefix tests. This contradiction gives $E(z)\in\mathcal U$.
Intersecting it with finitely many settled tests gives each $N(z,F)$,
so $\mathcal U$ converges to $z$.

This proves compactness. Indeed, a family of closed sets with the finite
intersection property extends to an ultrafilter, whose limit belongs to
every one of the closed sets. $\blacksquare$
