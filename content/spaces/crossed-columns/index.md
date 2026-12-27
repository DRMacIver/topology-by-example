---
name: Crossed columns
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CrossedColumns Empty
  module: TopologyByExample.Spaces.CrossedColumns
forms:
  subject: the space of crossed columns
---
## Definition

Put $\Omega=\omega_1$. Form a set of labels by starting with a root
$o$ and applying the following two operations finitely many times.
All labels are formal expressions, so each label other than $o$ has
a unique outermost operation and arguments.

* For a label $p$, an ordinal $a<\Omega$ and a function
  $f\colon\Omega\to\Omega$, form $B(p,a,f)$ with parent $p$.
* For labels $p,q$, form $J(p,q)$ with parents $p$ and $q$.

Write $t_{B(p,a,f)}=f$ and let $t_r$ be the constant zero function for
other labels $r$. Assign a countable ordinal $c(r)$ to each label by
$$
c(o)=0,\qquad c(B(p,a,f))=a,\qquad
c(J(p,q))=\max\{i,t_q(i)\}\quad\text{where }i=t_p(0).
$$

Each label $p$ indexes a column of points $(p,a)$, $a<\Omega$, in
increasing ordinal order, with a top $M_p$ adjoined. The only comparisons
between different columns are
$$
(p,a)\le M_r\quad\text{if }p\text{ is a parent of }r
\text{ and }a\le c(r).
$$
Give this ordered set its [Scott topology](../../glossary/scott-topology.md).

## Description

The tops of the columns $J(p,q)$ allow any two nonempty open sets to
[meet](hyperconnected.md). Yet the columns of large depth give a
[countable sequence of dense open sets with empty intersection](baire.md).

Every [compact set](compact.md) meets only finitely many columns below
their tops. This leads to [well-filteredness](well-filtered.md).
Two distinct labels have at most two common children, a restriction
that also gives [coherence](coherent.md). The entire space is an
[irreducible closed set without a generic point](quasi-sober.md).
