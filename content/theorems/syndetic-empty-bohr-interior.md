---
name: 'A syndetic set of integers whose differences have empty Bohr interior'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.syndetic_example
concerns:
  properties: [compact, metrizable]
  spaces: [circle]
references:
  - {source: pearl-2007-open-problems-ii, locator: 'Chapter 44, Question 2, p. 440', note: 'The motivating question'}
---
## Statement

Some $A\subseteq\mathbb Z$ has finitely many translates covering
$\mathbb Z$ while $A-A$ has empty interior in the Bohr topology,
the topology induced by all homomorphisms to the
[circle](../spaces/circle/index.md). For each sequence $(\alpha_j)$
in $\mathbb R/\mathbb Z$ and each integer $m$ there is a sequence
of integers $v_k$ eventually outside $A-A$ with $v_k\alpha_j\to
m\alpha_j$ for every $j$.

## Proof

Choose a [minimal shift with simultaneous rotation limits](minimal-shift-rotation-tests.md)
and take any point. It is moved by the shift, so its
[return times to a suitable neighbourhood](syndetic-returns-rotation-limits.md)
form the desired set. $\blacksquare$
