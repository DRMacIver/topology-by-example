---
value: true
status: lean
lean: instance
---
Let $S$ be sequentially closed and suppose $x\notin S$. Whenever $S$
meets a block in infinitely many points it contains the entire block.
Indeed, an injective sequence in the intersection converges to every
point of the block by its [cofinite topology](noetherian.md).

We first show that finitely many branches cover $S\cap D$ up to a finite
set. Otherwise call a subset of $S\cap D$ large if it admits no such
cover. Starting with $S\cap D$, at step $k$ split the current large set
according as $k\in F$ or $k\notin F$ for its pairs $(n,F)$. Keep a large
part, possible since a union of two sets admitting such covers also
admits one. The successive choices define a set $A$ of indices at which
membership was chosen.

Once $A$ is fixed, pick from each retained part in turn a fresh pair outside $B_A$.
This is possible by largeness. For $B\ne A$ take an index $k$ where
membership differs. From step $k$ onwards a chosen pair on $B_B$ must
have length at most $k$. There are only finitely many such pairs on
that branch. Thus the sequence eventually avoids every block and every
singleton, so it converges to $x$, a contradiction.

Let $\mathcal F$ be a finite family indexing a cover as above. Only
finitely many naturals in $S$ lie outside the corresponding blocks.
Otherwise some $A\in\mathcal A$ meets those remaining naturals infinitely
often. Then $A\notin\mathcal F$ and $C_A\subseteq S$, leaving infinitely
many points of $B_A$ outside the finite branch cover.

Thus finitely many blocks and points cover $S$. Each block on the list
is contained in $S$ or meets it in only finitely many points. Consequently
$S$ is a finite union of closed sets. $\blacksquare$
