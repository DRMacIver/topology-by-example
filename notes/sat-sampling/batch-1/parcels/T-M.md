# Parcel T-M: theorems of `R2-M-strongly-connected`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `M` (`staging/theory/sat-M/`,
`lean/TopologyByExample/Wip/SatM*.lean`). Results file: `notes/sat-sampling/results/R2-M-strongly-connected.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] Every connected strongly paracompact space is Lindelöf (star-finite covers of connected spaces are countable).
  - forbidden: connected, not lindelof, strongly-paracompact
- [3] A nonempty strongly connected shrinking space has a point whose only neighbourhood is the whole space; in particular it is compact and a k_{omega,1}-space.
  - forbidden: not compact, shrinking, strongly-connected
- [6] A normal strongly connected space is ultraconnected (Urysohn needs no T1), hence ultranormal.
  - forbidden: normal, strongly-connected, not ultranormal
- [8] If every open subspace is collectionwise normal, each discrete subspace D yields |D| disjoint nonempty open sets; so ccc (hence separable or countable pi-weight) gives countable spread.
  - forbidden: countable-chain-condition, not countable-spread, hereditarily-collectionwise-normal
- [13] A quasi-sober space with a base of compact open sets is strongly Choquet (so every spectral space is).
  - forbidden: compact-open-basis, quasi-sober, not strongly-choquet
- [14] Every space with the Scott topology of its specialisation preorder is a k1-space.
  - forbidden: not k1-space, scott
- [16] In a C-space each point has a neighbourhood inside a path-connected principal upper set, so path components are open (B-spaces are C-spaces).
  - forbidden: c-space, not open-path-components

Seven independent results; "connected + strongly paracompact ⇒ Lindelöf" and "normal + strongly connected ⇒ ultraconnected" first.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
