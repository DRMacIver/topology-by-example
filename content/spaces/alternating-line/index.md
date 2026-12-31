---
name: Isolated points alternating with intervals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlternatingLine.Space
  module: TopologyByExample.Spaces.AlternatingLineCompactCover
references:
  - {source: pikul-2020-locally-ordered, locator: "Example 2.5, pp. 117–118", note: "A variant with different interval endpoints."}
forms:
  subject: the space of isolated points alternating with intervals
---
## Definition

Put $a_n=4^{-n}$ for $n\ge 0$. Take the following subspace of
the usual real line.
$$
X=(-\infty,0]\ \cup\
\bigcup_{n\ge 0}\bigl(\{a_n\}\cup (2a_n,3a_n)\bigr).
$$

## Description

This [subspace of the real line](embeddable-in-real-line.md) is
[not locally orderable](locally-orderable.md). Near zero the
negative ray leaves only one side of a possible local order for
the isolated points and open intervals to approach zero.
