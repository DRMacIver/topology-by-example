---
value: true
status: lean
lean: instance
---
## Proof

Let $U$ be open and $x\in U$. Choose a basic neighbourhood $W\subseteq U$
of $x$ with cutoff $b$. Choose $a$ with $h(x)<a<b$ and lower the cutoff
to $a$, retaining the same deletions. Call this neighbourhood $V$.

Given an open cover of $U$, take a point of $W$ of height strictly between
$a$ and $b$. A cover member containing it contains a basic neighbourhood
with cutoff above $a$. Thus it covers $V$ except possibly for finitely many
points and parts of finitely many branches.

Consider one of these branches $B_K$. If it was deleted from $W$, it
misses $V$. If $t_K>a$, only finitely many of its points lie below $a$.
Otherwise $t_K\le a<b$, so all but finitely many of its upper points
belong to $W$, since other branches meet $B_K$ only finitely often.
Choose a cover member containing one such point. A basic neighbourhood
of that point inside the member has cutoff strictly above $t_K$ and
cannot delete $B_K$. It therefore covers all but finitely many points
of $B_K$.

After treating these finitely many branches, only finitely many points of
$V$ remain to be covered individually. Thus $V\ll U$. $\blacksquare$
