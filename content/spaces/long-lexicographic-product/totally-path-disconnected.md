---
value: true
status: lean
lean: instance
---
## Proof

Fix a countable ordinal $\alpha$. Define $c_\alpha:L\to K$ to send every earlier block to $m$, to send $(\alpha,x)$ to $x$, and to send every later block to $M$. This map is monotone and onto the densely ordered space $K$, hence continuous. Extend it to $L^*$ by $c_\alpha(\infty)=M$; the extension is again monotone, onto and continuous.

Any two distinct points in either factor are distinguished by the collapse belonging to the block of the smaller point. A path between them would therefore give a nonconstant path in $K$, contradicting [its total path disconnection](../lexicographic-hilbert-cube/totally-path-disconnected.md). Finally, the coordinate projections of a path in the product are constant, so the path itself is constant. $\blacksquare$
