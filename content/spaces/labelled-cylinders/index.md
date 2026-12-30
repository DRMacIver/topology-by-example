---
name: Labelled cylinder space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LabelledCylinders.Example
  module: TopologyByExample.Spaces.LabelledCylinders
forms:
  subject: the labelled cylinder space
---
## Definition

Give the alphabet $A=\mathbb N^{\mathbb N}$ the discrete topology.
The words form the product $D=A^{\mathbb N}$. Its basic open sets are
the cylinders
$$
[d]_m = \{e\in D : e(i)=d(i)\text{ for all }i<m\}.
$$
Write $D_a$ for the cylinder of all words with first letter $a\in A$.

*Rows and labels.* A row $r$ consists of a coordinate $k\in\mathbb N$,
words $d_0,d_1,\ldots$ called its centres, and lengths $m_0,m_1,\ldots$
greater than $k$. The centres agree before coordinate $k$ and have
pairwise distinct letters at $k$. We say the row splits at $k$.

Give each row a distinct label $\ell_r\in A$. This is possible since
$|A|=\mathfrak c$ and $\mathfrak c^{\aleph_0}=\mathfrak c$, so there
are at most $\mathfrak c$ rows. Append the label to the prescribed
prefix in each cylinder. The resulting cells and their tails are
$$
C_{r,n}=\{d\in[d_n]_{m_n}:d(m_n)=\ell_r\},\qquad
V_{r,j}=\bigcup_{n\ge j} C_{r,n}.
$$

*Heights.* Fix a letter $o$ and an injection
$a:[0,1]\times\mathbb N\to A$. Give a word $d$ height $h(d)=t$
if $d(0)=o$ and $d(1)=a(t,j)$ for some $j$. All other words have
height zero. A row is admissible if there is a $t\in[0,1]$ such that
every neighbourhood of $t$ contains the heights of all words in
some tail of the row.

*Choosing the rows.* Call a sequence of words sparse if their first
letters are distinct and the following holds for every row $s$.
Only finitely many words in the sequence both start with the first
letter of a centre of $s$ and contain $\ell_s$ somewhere.

Fix a letter $b$ that labels a row splitting at $0$. Choose a maximal
family $M$ of admissible rows in which each two distinct rows have
disjoint tails. The cutoffs may depend on the pair. We
[require the family to include](results/prescribed.md) both

* every row splitting at $0$ with sparse centres and constant lengths,
* every admissible row splitting at $1$ whose centres have letter $b$
  in all positions $i\ge 2$.

*The space.* To $D$ adjoin a point $p_r$ for each $r\in M$.
For $F\subseteq D$ put
$$
\widehat F=F\cup\{p_r:r\in M,\ V_{r,j}\subseteq F\text{ for some }j\}.
$$
We call $\widehat F$ the *enlargement* of $F$, or $F$ enlarged. The
cylinder $[d]_m$ has *length* $m$, and the tail $V_{r,j}$ has *cutoff* $j$.

The **labelled cylinder space** $X$ has as a base all $\widehat{[d]_m}$
and all $\widehat{V_{r,j}}$ for $r\in M$.

These sets cover $X$. At a word in the intersection of two basic sets,
the two traces on $D$ are open, so their intersection contains a cylinder
about the word. At an added point $p_r$ in the intersection, both traces
contain a tail of $r$, so both contain the tail with the larger cutoff.
In either case enlarging the smaller set gives a basic neighbourhood
in the intersection.

## Description

The labels keep the [base point-countable](point-countable-base.md).
Maximality gives [feeble compactness](feebly-compact.md), hence
[pseudocompactness](../../theorems/feebly-compact-implies-pseudocompact.md).
The space is also [Hausdorff](t2.md) and [Čech-complete](cech-complete.md).

The prescribed rows give two different obstructions. The sparse sequences
force the [covering dimension to be infinite](finite-dimensional.md).
The rows with fixed suffix prevent clopen sets from separating heights
zero and one. Thus $X$ is [zero-dimensional](zero-dimensional.md) but
[not strongly zero-dimensional](strongly-zero-dimensional.md).

Every nonempty open set contains [continuum many pairwise disjoint
nonempty clopen sets](results/branches.md) and a
[closed discrete set of size continuum](results/local-extent.md).
The same construction works with [arbitrarily large
alphabets](../../theorems/large-labelled-cylinder-spaces.md).
