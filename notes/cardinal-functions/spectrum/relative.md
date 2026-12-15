# Relative model with a high singular power

Fix an initial countable transitive model with CH, 2^ℵ₁=ℵ₂, and a lower bound
ℵ_(ω+n+1) ≤ (ℵ_ω)^ℵ₀. No existence assertion about this initial model is used.
The aim is to retain this lower bound, while giving continuum ℵ₇, the branch
family of size ℵ_ω, and ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠 in the final model.

First note that the proof that Add(ω₂, Λ) satisfies the ℵ₃ chain condition uses
only ℵ₂^ℵ₁ = ℵ₂ to bound its collection of codes. The assumed power of ℵ₁
implies this equality by flattening a sequence of subsets of ℵ₁ into a subset
of ℵ₁ × ℵ₁. Consequently the previous preservation arguments for the alephs
and the successor operation apply throughout, with no global GCH assumption.

Within the ground let δ be the successor of ℵ_ω, κ the cardinal of the power
set of δ, and Λ the successor of κ. Then ℵ_(ω+2) ≤ κ by Cantor, and κ absorbs
its ℵ₁ power since ℵ₁ × δ injects into δ. No assumption about the actual
value of κ or Λ is necessary. Adding Λ many subsets of ω₂ preserves CH and
κ^ℵ₁ = κ by distributivity and makes 2^ℵ₂ at least Λ. Add κ subsets of ω₁
next, producing the desired branch family, retaining CH and giving 2^ℵ₁ = κ
by counting names with the ℵ₂ chain condition. Finally add ℵ₇ Cohen reals to
give the prescribed continuum. This preserves the desired family and
2^ℵ₁ = κ, while 2^𝔠 ≥ 2^ℵ₂ ≥ Λ. At every stage ℵ_ω and its finite successors
are preserved, and old ω-sequences in ℵ_ω are still ω-sequences, hence the
given lower bound survives.

The argument uses a single generic extension helper at each stage, with
a parameter for the additional statements being carried along, so the proof
is shared with the earlier forcing from a constructible ground.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
