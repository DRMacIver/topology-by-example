---
name: 'Shifting isolated points into a convergent sequence'
kind: general
concerns: {properties: [compact-open-homeo-group, t2]}
status: lean
lean: TopologyByExample.CompactOpenShifts.not_compactOpenHomeoGroup
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space. Let $(y_n)$ be a sequence of distinct isolated points converging to a point $p$, and let $(e_n)$ be a sequence of distinct isolated points
such that every point of $X$ has a neighbourhood containing $e_n$ for only finitely many $n$. Then $X$ does not have a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Some open neighbourhood $V$ of $p$ contains $e_n$ for only finitely many $n$. Omitting finitely many terms from both
sequences, we may assume that $y_n \in V$ and $e_n \notin V$ for all $n$. In particular no $e_n$ is a term of $(y_n)$.

We show that inversion is not continuous on the homeomorphism group in the compact-open topology.

*The shifts.* For $N \in \mathbb N$ and $n \ge 0$ put $a_n = y_{N+n}$ and $a_{-1-n} = e_{N+n}$. This gives distinct isolated points $a_n$,
$n \in \mathbb Z$. Let $f_N$ map $a_n$ to $a_{n+1}$ and fix all other points. It is a bijection of $X$. We show that it is
continuous. It is continuous at each $a_n$, because $a_n$ is isolated. Let $x$ be another point and let $U$ be a
neighbourhood of $x$. The points $a_n$ with $n < 0$ avoid some neighbourhood of $x$, except for finitely many. If $x \neq p$, the same is true of
the points $a_n$ with $n \ge 0$, because $X$ is Hausdorff. If $x = p$, then $a_{n+1} \in U$ for all but finitely many $n \ge 0$. In both cases $x$ has a neighbourhood
$U' \subseteq U$ that contains only finitely many $a_n$ with $a_{n+1} \notin U$. Finite sets are closed, so removing these points
leaves a neighbourhood of $x$ that $f_N$ maps into $U$. The same argument applies to $f_N^{-1}$, which maps $a_{n+1}$ to $a_n$. So $f_N$ is a homeomorphism.

*The shifts converge to the identity.* Let $K$ be compact, let $U$ be open and suppose that $K \subseteq U$. By compactness $K$ contains
$e_n$ for only finitely many $n$. If $p \in K$, then $y_n \in U$ for all large $n$. If $p \notin K$, then $y_n \notin K$ for all large $n$, since
$K$ is closed. So for all large $N$ the set $K$ contains no $e_{N+n}$, and whenever it contains $y_{N+n}$ we have $y_{N+n+1} \in U$. For these $N$,
$f_N(K) \subseteq U$.

*The inverses do not.* Let $L = \{p\} \cup \{y_n : n \in \mathbb N\}$, which is compact and contained in $V$. For every $N$ we have
$f_N^{-1}(y_N) = e_N \notin V$. So no $f_N^{-1}$ belongs to the neighbourhood of the identity that consists of the homeomorphisms
mapping $L$ into $V$. $\blacksquare$
