---
name: Every nonempty zero-dimensional compactum is a factor of a homogeneous compactum
kind: general
concerns:
  properties: [compact, t2, zero-dimensional, homogeneous]
status: lean
lean: TopologyByExample.HomogeneousExtension.exists_homogeneous_product
references:
- source: van-mill-reed-1990-open-problems
  locator: Ch. 16 (Kunen), Section 1, p. 265
- source: hart-van-mill-2025
  locator: Section 6, Question 40, p. 13
- source: pearl-2007-open-problems-ii
  locator: Ch. 21, Problem 4, p. 192
---

## Statement

Every nonempty [zero-dimensional](../properties/zero-dimensional.md)
compact Hausdorff space $K$ has a nonempty zero-dimensional compact
Hausdorff cofactor $Y$ such that $K\times Y$ is
[homogeneous](../properties/homogeneous.md). Consequently every nonempty
compact Hausdorff space is a continuous image of a homogeneous compact
Hausdorff space.

## Proof

Fix a point $p\in K$. We first construct a nonempty zero-dimensional
compact Hausdorff space $D=D(K,p)$ with the following property:

For every $d\in D$ there is a homeomorphism $e:D\to K\times D$ such
that the first coordinate of $e(d)$ is $p$.

**Clopen tests and branches.** Well-order the clopen subsets of $K$
which omit $p$, writing them as $(C_i)_{i\in I}$. They cover
$K\setminus\{p\}$. A branch is a function $s:I\to\{0,1\}$.
Write $s\mathrel{\Delta_i}t$ if their first difference is at $i$.
Suppose an assignment $s\mapsto x_s\in K$ satisfies
$$
s\mathrel{\Delta_i}t\quad\Longrightarrow\quad
x_s\notin C_i\ \text{or}\ x_t\notin C_i.
$$
It has a branch of value $p$. Construct $s$ by well-founded recursion:
at $i$ set $s(i)=1$ if some branch agreeing with the chosen prefix has
bit $0$ and value in $C_i$; otherwise set $s(i)=0$. In either case
$x_s\notin C_i$. This holds for every $i$, so $x_s=p$.

**Terms and constraints.** Let $T$ consist of finite well-founded terms
$u=(s,S,n,F)$, where $s$ is a branch, $S\subseteq I$ is finite,
$n\in\mathbb N$, and $F$ is a finite list of terms. Write
$s_u,S_u,F_u$ for the corresponding entries and $r_s=(s,\varnothing,0,[])$.
The space $D$ is the closed subspace of $K^T$ defined by
$$
 i\in S_u\ \Longrightarrow\ d(u)\notin C_i,
$$
and
$$
 s_u\mathrel{\Delta_i}s_v,\quad v\notin F_u,\quad u\notin F_v
 \quad\Longrightarrow\quad d(u)\notin C_i\ \text{or}\ d(v)\notin C_i .
$$
The constant assignment $p$ is in $D$ and all constraints are clopen.
Thus $D$ is nonempty, compact, Hausdorff and zero-dimensional. Restricting
any $d\in D$ to the roots $r_s$ gives the branch assignment just considered.
In particular some root has value $p$.

**Removing a root.** Fix $r=r_a$ and a prospective root value $z\in K$.
For a branch $s$, put
$$
 A_z(s)=\{i:s\mathrel{\Delta_i}a\text{ and }z\in C_i\}.
$$
This set has at most one element. Removing the coordinate $r$ converts
the restrictions involving $r$ into unary exclusions: the new exclusion
set of a term $u\ne r$ is $R=S_u$ if $r\in F_u$, and
$R=S_u\cup A_z(s_u)$ otherwise.

There is a bijection $b_z:T\setminus\{r\}\to T$ having exactly this
effect on exclusion sets, preserving branches, and taking each remaining
exception list to the list of images of its non-root members. Here are
details of its construction. Encode the locations of occurrences of $r$
in $F_u$ by a finite Boolean mask $m$ (true denotes a root). Let $k$ be
the number of false entries. For a given $s,R,k$, consider all triples
$(S,n,m)$ for which
$$
 (\text{if }m\text{ contains true then }S\text{ else }S\cup A_z(s))=R,
 \qquad \#\{j:m_j=0\}=k,
$$
excluding the triple corresponding to $r$ when $s=a$.
This set of triples is countably infinite: $S\subseteq R$ and there are
only countably many finite masks and natural numbers; moreover take
$S=R$ with a mask containing one true followed by $k$ false entries and
vary $n$. Choose a bijection of each such code set with $\mathbb N$,
depending only on $a,s,A_z(s),R,k$.

Recursively transform the non-root children of $u$, delete the root
children, and form the new term from branch $s$, label $R$, the natural
number coding $(S,n,m)$, and the resulting list of transformed children.
To invert, read the code using the new label and list length, recursively
decode the children, and reinsert roots according to the mask. The
excluded root code ensures that decoded terms are not $r$. Induction on
finite terms proves that these procedures are inverse. For $u,v\ne r$,
membership $v\in F_u$ is equivalent to membership of $b_z(v)$ in the
exception list of $b_z(u)$.

For fixed $u$, its new index $b_z(u)$ is locally constant as a function
of $z$: its label and code depend on $A_z(s_u)$, which is locally
constant by clopenness of the test at the unique possible first difference,
and the finitely many child indices have the same property by induction.

Now define $P:K\times D\to D$ by
$$
 P(z,d)(r)=z,\qquad P(z,d)(u)=d(b_z(u))\quad(u\ne r).
$$
The binary restrictions between non-root coordinates are unchanged under
the bijection; those involving the root are precisely the added unary
exclusions. The original unary restrictions are also preserved. Thus
$P$ is well-defined, and it has the inverse obtained by reading the root
value and applying $b_z^{-1}$ to recover the other coordinates.
Local constancy of the indices gives continuity coordinate by coordinate.
Since its domain is compact and its codomain Hausdorff, $P$ is a
homeomorphism. If $d(r)=p$, its inverse has first coordinate $p$.
Together with the root argument, this proves the pointed splitting
property.

**The homogeneous compactum.** Put $K_0=K$ and
$$
 K_{n+1}=\prod_{p\in K_n}D(K_n,p),\qquad
 H=\prod_{n\in\mathbb N}K_n^{\mathbb N},\qquad
 M=\prod_{n\in\mathbb N}\prod_{m\in\mathbb N}\prod_{p\in K_n}K_n.
$$
All these spaces are nonempty zero-dimensional compact Hausdorff.
The marked point of $M$ takes the value $p$ at $(n,m,p)$.
For any $x\in H$, apply the pointed splitting property at every
coordinate of every level $n+1$. Regrouping the factors gives a
homeomorphism $H\to M\times H$ which sends $x$ to $(\mathrm{mark},y)$
for some $y\in H$.

For each $n$ and $p\in K_n$, choose a bijection
$$
 \mathbb N\cong \mathbb N\sqcup\{m\in\mathbb N:y_n(m)=p\}.
$$
By reindexing coordinates using these bijections, the factor
$K_n^{\mathbb N}$ of the residual $H$ can be absorbed into the
corresponding level of $M$. Indeed, for each $p$ the old infinitely many
coordinates marked $p$ are combined with exactly those additional
coordinates whose values at $y_n$ equal $p$. This is a homeomorphism
$M\times H\to M$ carrying $(\mathrm{mark},y)$ to $\mathrm{mark}$.
We have therefore produced, for every $x\in H$, a homeomorphism
$H\to M$ carrying $x$ to the same point. Composing two such maps shows
that $H$ is homogeneous. Finally $K\times H\cong H$ by shifting the
countably many copies of $K_0$ at level zero. Take $Y=H$.

**Consequences.** Apply the theorem to the Stone–Čech remainder of the
natural numbers to obtain TBE-OP-0283, and project the resulting product
onto the remainder to refute TBE-OP-0274. Applying it to the space of
ultrafilters on the natural numbers and projecting gives the negative
answer to TBE-OP-0195. For arbitrary nonempty compact Hausdorff $X$,
the Stone–Čech compactification of its underlying discrete set is
zero-dimensional and compact Hausdorff, and the identity map to $X$
extends to a continuous surjection. Apply the factor theorem to this
compactification and compose the projection with the surjection. This
proves TBE-OP-0072. The factor theorem itself proves TBE-OP-0400.

$\blacksquare$

The construction and its Lean formalization were developed by ChatGPT
(OpenAI's GPT-6.3 Astra and GPT-6.2 models) under the direction of Vadim.
