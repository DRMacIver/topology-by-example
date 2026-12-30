---
name: 'A fixed point or a return to an indecomposable subcontinuum'
kind: general
concerns:
  properties: [continuum-space, fixed-point-property]
status: lean
lean: TopologyByExample.SubcontinuumMaps.exists_fixed_or_indecomposable
references:
  - {source: manka-2012-tree-like-fixed-points, locator: "Theorem 1.4, p. 114", note: "the case of tree-like metric continua"}
---
## Statement

Let $X$ be a nonempty [continuum](../properties/continuum-space.md)
that is [hereditarily unicoherent](hereditarily-unicoherent-ends.md).
For each continuous $f:X\to X$, either $f$ has a fixed point or
there is a nondegenerate [indecomposable](indecomposable-subcontinua-nowhere-dense.md)
subcontinuum $W$ with $W\cap f(W)\ne\varnothing$.

## Proof

Suppose both conclusions fail. Every subcontinuum meeting its
image is then nondegenerate and is a union of two proper
subcontinua. Use the notation for
[spans, parts, remainders and ends](hereditarily-unicoherent-ends.md)
and [admissibility](hereditarily-unicoherent-attachment.md).
We will first minimise a subcontinuum, then maximise an
admissible subcontinuum inside it. Its end will contradict
the original minimality.

*The first minimisation.* Consider the following condition on $R$.
Whenever $a\in R$ and $D$ is admissible at $a$ with
$D\not\subseteq R$, require
$$
 R\subseteq\overline{D\setminus R}.
$$
This holds for $X$ and passes to intersections. Indeed, if $D$
leaves the intersection, it leaves some member.

By Zorn's lemma choose a minimal subcontinuum $R$ meeting its
image and satisfying this condition. Here and below,
[intersections of descending chains](directed-intersection-subcontinua.md)
of subcontinua are subcontinua. Meeting the image persists by
compactness applied to the nonempty closed sets $H\cap f^{-1}(H)$
for members $H$ of the chain.

*Getting started inside $R$.* Choose a minimal subcontinuum
$M\subseteq R$ meeting its image, dropping the extra condition.
Write $a,f(a)\in M$. Then $M=[a,f(a)]$ by minimality.
Write $M=P\cup Q$ with $P,Q$ proper subcontinua, $f(a)\in P$.
Then $F=R(M,P)\subseteq Q$ misses its image by minimality of $M$.
Since $a\in F$, we have $f(a)\in f(F)$. Apply the
[cutting argument](hereditarily-unicoherent-extension.md) with
$B=M$, $b=f(a)$. It gives $F$ admissible at $a$.
Also $F$ meets $P$, whereas $a\notin P$, so $F$ is nondegenerate.

*Maximisation.* If $C$ is admissible at $a$ and a subcontinuum
$P$ contains $a$ but does not contain $C$, there is a
subcontinuum $J$ missing $P$ and containing $x,f(x)$ for some
$x\in C$. Indeed apply admissibility to the part $C\cap P$.
A resulting $J$ meeting $P$ would meet $C\cap P$ since it
meets $C$ and $J\cap(C\cup P)$ is connected.

The closure $C$ of a nonempty increasing union of subcontinua
admissible at $a$ is admissible there. It is connected since
they contain $a$. For any part at $a$ of $C$, one member
escapes the part, giving the required $J$ by the preceding
paragraph. For any two parts a single member escapes both by
the chain condition. Its intersections with the two parts
are proper parts and cannot cover that member.

Zorn's lemma therefore gives a maximal $C$ admissible at $a$
with $F\subseteq C\subseteq R$. Its end $T=T(a,C)$ meets its
image. Otherwise the [extension lemma](hereditarily-unicoherent-extension.md)
gives a strictly larger admissible $D$ with
$a\notin\overline{D\setminus C}$. By maximality $D$ leaves $R$,
contradicting $a\in R\subseteq\overline{D\setminus R}$.

*Properties of the end.* The [end lemma](hereditarily-unicoherent-ends.md)
gives $[a,b]=C$ for every $b\in T$, so every part at $a$
misses $T$. Moreover $C\setminus T$ is dense in $C$. Indeed,
let $G$ be the closure of the union of all parts at $a$.
It is a subcontinuum containing $a$, and $G\cup T=C$ by the
definition of $T$. If $G$ were proper, it would be a part
missing $T$, contradicting connectedness. This proves density.

*Passing the condition to $T$.* Let $b\in T$ and suppose $D$
is admissible at $b$ with $D\not\subseteq T$. We must prove
$T\subseteq\overline{D\setminus T}$.

If $C\cap D$ contains a point $z$ outside $T$, some part $P$
of $C$ at $a$ contains $z$. Then $P\cup D$ contains
$[a,b]=C$. By the density just proved,
$$
 C\subseteq P\cup\overline{D\setminus T}.
$$
Since $P$ misses $T$, this suffices.

Otherwise $C\cap D\subseteq T$. Every subcontinuum containing
$a$ and meeting $D$ meets $C\cap D$ by hereditary unicoherence,
so it contains $C$. We claim $C\cup D$ is admissible at $a$.
Any part $P$ there meeting $D$ contains $C$, and its intersection
with $D$ is a proper part at $b$. Two parts cannot cover the
union, since neither can contain $D$, and if both meet $D$ their
intersections cannot cover $D$. To find a witness missing $P$,
use admissibility of $D$ at $b$ and the observation in the
maximisation step if $P$ meets $D$. If $P$ misses $D$, use
admissibility of $C$ at $a$, since $b\in C\setminus P$.

Now $D\not\subseteq C$, so maximality gives
$C\cup D\not\subseteq R$. The condition on $R$ yields
$$
 T\subseteq R\subseteq\overline{(C\cup D)\setminus R}
 \subseteq\overline{D\setminus T}.
$$
Thus $T$ satisfies the condition and meets its image. It is a
proper subcontinuum of $R$ since the part $\{a\}$ misses it.
This contradicts minimality of $R$. $\blacksquare$
