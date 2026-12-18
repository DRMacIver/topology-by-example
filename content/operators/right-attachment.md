---
name: Right attachment
arity: 1
lean: TopologyByExample.RightAttachment {arg1}
notation: 'R({arg1})'
phrase: the right attachment of {arg1}
---
## Definition

The **right attachment** $R(X)$ consists of $P=\mathbb Q\times X$,
a second copy $\{s_q:q\in\mathbb Q\}$ of the rationals and one further
point $p$. Call $s_q$ the shadow of $q$. Give $P$ its product topology
and make it open. The point $p$ is isolated. At $s_q$ take the basic
open neighbourhoods
$$
W(q,r)=\{p\}\cup\{s_t:q\le t<r\}\cup((q,r)\times X)
\qquad (q<r,\ r\in\mathbb Q).
$$
Here intervals are taken in $\mathbb Q$. Each such set contains
$W(t,r)$ at every shadow $s_t$ in it, and its trace on $P$ is open.
For a fixed left endpoint the smaller right endpoint gives the
intersection of two basic neighbourhoods.

## Notes

Every neighbourhood of a shadow contains the same isolated point $p$.
The attachment is [connected](../theorems/right-attachment-connected.md),
and $p$ is a dispersion point whenever $X$ is totally disconnected.
