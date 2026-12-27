---
name: 'Isolation of a coincidence'
order: 3
status: lean
lean: TopologyByExample.RankedTrace.isolated
---
## Statement

Let $g$ be a real analytic diffeomorphism of the line different from
the identity. Every solution of $g(e(a))=e(b)$ is isolated among the
solutions in $B\times B$.

## Proof

Suppose other solutions $(u,v)$ approach $(a,b)$. Then $u\ne a$
and $v\ne b$. By [comparing indices](indices.md) for $g$ and its
inverse, the first differing indicators of $u,a$ and $v,b$ eventually
have the same index $n$. This index tends to infinity.

If $a$ and $b$ differ at a bit, take prefixes through that bit.
Eventually $u,v$ have the respective prefixes. Also $w_n$ is eventually
longer than either prefix, since only finitely many words have bounded
length. An indicator change means $w_n$ is a prefix of one of the two
branches being compared. It would therefore extend both incompatible
prefixes. Thus $a=b$.

Both $u$ and $v$ flip the same bit of the indicator sequence at $n$
and agree through that index. Write $x=e(a)$ and $z=e(u)$. Then
$$
  |g(z)-z|\le 2q_{n+1},\qquad |z-x|\ge q_n/2.
$$
The recurrence makes $q_{n+1}=o(q_n^k)$ for every fixed $k$.
But $g-\mathrm{id}$ is analytic and cannot vanish in a neighbourhood
of $x$ by the identity theorem. Factoring out its finite order of
vanishing at $x$ gives $|g(z)-z|\ge c|z-x|^k$ near $x$ for some
$c>0$ and $k$. This is impossible. $\blacksquare$
