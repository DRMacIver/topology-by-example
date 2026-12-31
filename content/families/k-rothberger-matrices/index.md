---
name: '$k$-Rothberger matrix fans'
parameters: 'two amalgamation conditions $P,Q$, a bounding ideal, a list of sequences and a family of generators as below'
conditions:
  - id: half
    statement: '$P=\alpha_{1.5}$ and $Q=\alpha_1$'
    lean: 'c.plan.yes = .half ∧ c.plan.no = .one'
  - id: two
    statement: '$P=\alpha_2$ and $Q=\alpha_{1.5}$'
    lean: 'c.plan.yes = .two ∧ c.plan.no = .half'
  - id: three
    statement: '$P=\alpha_3$ and $Q=\alpha_2$'
    lean: 'c.plan.yes = .three ∧ c.plan.no = .two'
  - id: four
    statement: '$P=\alpha_4$ and $Q=\alpha_3$'
    lean: 'c.plan.yes = .four ∧ c.plan.no = .three'
lean:
  binders: '(c : TopologyByExample.Alpha.Rothberger.Construction)'
  space: 'TopologyByExample.Alpha.Rothberger.Construction.Fan c'
  module: TopologyByExample.Spaces.AlphaRothberger
forms:
  subject: 'a $k$-Rothberger matrix fan'
---
## Definition

Adjoin a point $\infty$ to $D=\mathbb N\times\mathbb N$. Write
$R_i=\{i\}\times\mathbb N$. Choose $P,Q$ and an ideal $\mathcal I$
on $D$ as in the [matrix construction](../alpha-matrices/index.md).
Thus every row lies in $\mathcal I$, every eligible sequence of
infinite subsets of $D$ has a $P$-amalgamation in $\mathcal I$,
and no member of $\mathcal I$ captures the rows as required by $Q$.

For a sequence $E=(E_n)_{n\in\mathbb N}$ of subsets of $D$, say
that $E$ *avoids* $B$ if for every finite $F\subseteq D$ some $E_n$
is disjoint from $B\cup F$. Fix a list $(E^\xi)_{\xi<\omega_1}$ of
such sequences in one of the following ways.

* For $P\in\{\alpha_2,\alpha_3,\alpha_4\}$ the list may simply
  enumerate all such sequences. The
  [continuum hypothesis](../../axioms/ch.md) suffices since there
  are $\mathfrak c$ of them.
* For any $P$ one may use a list that
  [predicts tables of choices](results/prediction.md).
  [Diamond](../../axioms/diamond.md) gives such a list.

Take generators $(A_\alpha)_{\alpha<\omega_1}$ in $\mathcal I$.
For finite $s\subseteq\omega_1$ put $A(s)=\bigcup_{\alpha\in s}A_\alpha$.
A set is *small* if it is contained in some $A(s)$ up to finitely many
points. A set is *orthogonal* if it meets each $A_\alpha$ finitely.
Require the following properties.

* Every row is small, and every eligible sequence of infinite small
  sets has a small $P$-amalgamation.
* Every set that is not small contains an infinite orthogonal set.
* There is a countable ordinal $b$ with the following property.
  Suppose $\alpha\ge b$, $\xi\le\alpha$, and every term of $E^\xi$
  is orthogonal. For $P=\alpha_1$ or $\alpha_{1.5}$, suppose also
  that $E^\xi$ avoids $A(t)$ for every finite $t\subseteq\alpha$.
  Whenever $s\subseteq\alpha$ is finite and $E^\xi$ avoids $A(s)$,
  it avoids $A(s)\cup A_\alpha$.

[Such generators exist under CH](results/generators.md).
Declare the points of $D$ isolated. The open neighbourhoods of
$\infty$ are the complements of orthogonal sets. This gives a topology
since orthogonal sets are closed under subsets and finite unions.

## Description

These [countable](values/countable.md) [Hausdorff](values/t2.md)
[Fréchet–Urysohn](values/frechet-urysohn.md) spaces are
[$k$-Rothberger](values/k-rothberger.md). Each
[satisfies $P$ and fails $Q$](results/separation.md). Thus single
choices from compact covers are compatible with every successive
separation in the $\alpha$-hierarchy under diamond, and with the
last three under CH.

The four examples are
[hereditarily Lindelöf](../../theorems/countable-implies-hereditarily-lindelof.md)
and [$R_1$](../../theorems/t2-implies-r1.md). The implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](../../theorems/alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](../../theorems/alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](../../theorems/alpha-2-implies-alpha-3.md)
and [$\alpha_3\Rightarrow\alpha_4$](../../theorems/alpha-3-implies-alpha-4.md)
show that each satisfies $\alpha_4$ and fails $\alpha_1$.
By the [game theorem](../../theorems/alpha-4-r1-hereditarily-lindelof-strategic-k-menger-alpha-1.md),
none is strategically $k$-Menger.
