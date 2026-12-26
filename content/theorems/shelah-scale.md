---
name: Shelah’s scale theorem at $\aleph_\omega$
kind: general
status: lean
lean: TopologyByExample.KojmanShelah.shelah_scale
references:
- {source: kojman-shelah-dowker, locator: "§2, Theorem 1 and Claims 3–4"}
---
## Statement

For some infinite set $S$ of integers greater than one there is a strictly
increasing cofinal sequence of length $\omega_{\omega+1}$ in
$\prod_{k\in S}\omega_k$ under strict eventual domination.

## Proof

Take the [normalized scale](kojman-shelah-scale.md). Its first condition
gives strict increase and its second condition gives cofinality. $\blacksquare$
