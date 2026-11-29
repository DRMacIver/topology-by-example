---
value: true
status: lean
lean: instance
---
## Proof

It suffices to show that every family of basic open sets $\widehat{A}$ covering
$\beta\mathbb{N}$ has a finite subcover, since every open cover can be refined
to one by basic sets. Suppose that the sets $\widehat{A_i}$, $i \in I$, cover
$\beta\mathbb{N}$ but no finitely many do. Then for all $i_1, \dots, i_k$ the
set $\mathbb{N} \setminus (A_{i_1} \cup \dots \cup A_{i_k})$ is nonempty:
otherwise every ultrafilter contains one of $A_{i_1}, \dots, A_{i_k}$, so these
finitely many basic sets would cover. So the sets $\mathbb{N} \setminus A_i$
have the finite intersection property and are contained in some ultrafilter
$u$. Then $A_i \notin u$ for every $i$, so $u$ lies in no $\widehat{A_i}$, a
contradiction. $\blacksquare$
