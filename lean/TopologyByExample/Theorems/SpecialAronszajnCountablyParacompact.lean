/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.Paracompactness

/-!
# Under `♢`, special Aronszajn trees are not countably paracompact

A *special* `ω₁`-tree is one that is a countable union of antichains. With the tree topology (a
node with predecessors has the intervals `(s, t]`, `s < t`, as a neighbourhood base), Watson showed
that if `♢_S` holds for every stationary `S ⊆ ω₁`, then no special Aronszajn tree is countably
paracompact. We prove this from `♢_S` for functions (`TopologyByExample.SpecialAronszajn.DiamondOn`)
for every stationary `S`; this follows from Fleissner's `♢` for stationary systems at `ℵ₁`, by
applying it to the constant system with value `S`.

The proof. Colour each node by the first antichain containing it. Choosing one node `τ α` on each
limit level `α`, some colour occurs on a stationary set `S` of levels, so `D = τ[S]` is an
antichain, and every subset of an antichain is closed. Fix a function `g : S → ℕ`, to be chosen.
The closed sets `Fₖ = τ[{α ∈ S | k ≤ g α}]` decrease to the empty set; if the tree were countably
paracompact there would be decreasing open sets `Gₖ ⊇ Fₖ` with `⋂ cl Gₖ = ∅`. For `α ∈ S` choose
`m α` with `τ α ∉ cl G (m α)` and `s α < τ α` with `(s α, τ α] ⊆ G (g α) \ cl G (m α)`; then the
intervals of `α` and `β` are disjoint whenever `m β ≤ g α`. The value `g α` is chosen from the
`♢`-guess of `(s β, m β)` for `β < α`: the least `k` such that for every `h < α` some `β < α` in
`S` with `m β ≤ k` has a node of height above `h` in its interval and below `τ α`. Where the guess
is right this value would make the intervals of `α` and some `β` meet, so no such `k` exists there;
but pressing down on the stationary set of right guesses, fixing the height of `s α` and the value
of `m α`, and going to a closure point of a suitable function gives a stage where `m α` itself is
such a `k`.

## Main statements

* `TopologyByExample.SpecialAronszajn.not_countablyParacompactSpace_of_diamondOn`: the theorem for
  trees with heights in a regular order of cofinality `ℵ₁`.
* `TopologyByExample.SpecialAronszajn.diamondOn_of_diamondStat`: `♢` for stationary systems at `ℵ₁`
  gives `♢_S` for functions for every stationary `S`.
* `TopologyByExample.SpecialAronszajn.not_countablyParacompactSpace_of_diamondStat`: the theorem for
  trees with heights in `OmegaOne`, under `♢` for stationary systems.

## References

* W. S. Watson, *Separation in countably paracompact spaces*, Trans. Amer. Math. Soc. 290 (1985),
  as reported in Watson's chapter of *Open Problems in Topology* (1990), Problem 27; the proof here
  is written independently of the paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order
open scoped Ordinal

namespace TopologyByExample.SpecialAronszajn

variable {W : Type} [LinearOrder W] [WellFoundedLT W]

/-- `♢_S` for functions: a sequence of guesses `γ α : Iio α → W` such that every function
`f : W → W` is guessed correctly below `α` for stationarily many `α ∈ S`. -/
def DiamondOn (S : Set W) : Prop :=
  ∃ γ : (α : W) → Iio α → W, ∀ f : W → W,
    IsStationary {α | α ∈ S ∧ ∀ β : Iio α, f β = γ α β}

/-- Every subset of an antichain is closed in the tree topology. -/
private theorem isClosed_of_subset_antichain {T : Type} [PartialOrder T] [TopologicalSpace T]
    (htop : ∀ U : Set T, IsOpen U ↔
      ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U)
    {A B : Set T} (hA : ∀ x ∈ A, ∀ y ∈ A, x ≤ y → x = y) (hB : B ⊆ A) : IsClosed B := by
  rw [← isOpen_compl_iff, htop]
  intro t ht
  by_cases hp : ∃ s, s < t
  · right
    by_cases hb : ∃ b ∈ B, b < t
    · obtain ⟨b, hbB, hbt⟩ := hb
      exact ⟨b, hbt, fun x hx hxB ↦ hx.1.ne (hA b (hB hbB) x (hB hxB) hx.1.le)⟩
    · obtain ⟨s, hs⟩ := hp
      refine ⟨s, hs, fun x hx hxB ↦ ?_⟩
      rcases hx.2.lt_or_eq with h | rfl
      · exact hb ⟨x, hxB, h⟩
      · exact ht hxB
  · left
    exact fun s hs ↦ hp ⟨s, hs⟩

omit [WellFoundedLT W] in
/-- In an order of cofinality `ℵ₁`, every countable set has a strict upper bound. -/
private theorem exists_gt_of_countable [NoMaxOrder W] (hcof : Order.cof W = ℵ₁) {Z : Set W}
    (hZ : Z.Countable) : ∃ b, ∀ z ∈ Z, z < b := by
  by_contra! h
  have hc : IsCofinal Z := fun a ↦ by
    obtain ⟨b, hb⟩ := exists_gt a
    obtain ⟨z, hz, hbz⟩ := h b
    exact ⟨z, hz, hb.le.trans hbz⟩
  have h1 := Order.cof_le hc
  rw [hcof] at h1
  exact (h1.trans (le_aleph0_iff_set_countable.2 hZ)).not_gt aleph0_lt_aleph_one

/-- **Watson's theorem**, for trees with heights in a regular order `W` of cofinality `ℵ₁`: if
`♢_S` holds for functions for every stationary `S ⊆ W`, then a special tree of height `W` with
countable nonempty levels is not countably paracompact in the tree topology. -/
theorem not_countablyParacompactSpace_of_diamondOn [IsRegularCardinalOrder W] [NoMaxOrder W]
    (hcof : Order.cof W = ℵ₁) {T : Type} [PartialOrder T] [TopologicalSpace T] (ht : T → W)
    (hmono : ∀ s t : T, s < t → ht s < ht t)
    (hpred : ∀ (t : T) (β : W), β < ht t → ∃ s < t, ht s = β)
    (hlin : ∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a)
    (hlev : ∀ α : W, (ht ⁻¹' {α}).Countable ∧ (ht ⁻¹' {α}).Nonempty)
    (hspec : ∃ A : ℕ → Set T, (⋃ n, A n = Set.univ) ∧ ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y)
    (htop : ∀ U : Set T, IsOpen U ↔
      ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U)
    (hdiam : ∀ S : Set W, IsStationary S → DiamondOn S) :
    ¬ TopologyByExample.CountablyParacompactSpace T := by
  classical
  intro hCP
  have hcf : Order.cof W ≠ ℵ₀ := by rw [hcof]; exact aleph0_lt_aleph_one.ne'
  have hle : ∀ {a b : T}, a ≤ b → ht a ≤ ht b := fun h ↦ by
    rcases h.lt_or_eq with h | rfl
    · exact (hmono _ _ h).le
    · exact le_rfl
  obtain ⟨A, hAU, hA⟩ := hspec
  have hcov : ∀ t : T, ∃ n, t ∈ A n := fun t ↦ mem_iUnion.1 (hAU.symm ▸ mem_univ t)
  let col : T → ℕ := fun t ↦ Nat.find (hcov t)
  have hcolA : ∀ t, t ∈ A (col t) := fun t ↦ Nat.find_spec (hcov t)
  choose τ hτ using fun α ↦ (hlev α).2
  have hτ' : ∀ α, ht (τ α) = α := hτ
  have hτinj : ∀ {α β : W}, τ α = τ β → α = β := fun {α β} h ↦ by rw [← hτ' α, h, hτ']
  -- the club of limit stages
  have hWne : Nonempty W := by
    have h1 := Order.cof_le_cardinalMk (α := W)
    rw [hcof] at h1
    exact Cardinal.mk_ne_zero_iff.1 (aleph_pos 1 |>.trans_le h1).ne'
  obtain ⟨w₀⟩ := hWne
  have : Nonempty W := ⟨w₀⟩
  choose nx hnx using fun b : W ↦ exists_gt b
  let L : Set W := {a | ∀ b < a, a ∈ Ioi (nx b)} ∩ Ioi w₀
  have hL : IsClub L := (IsClub.diag hcf fun b ↦ isClub_Ioi (nx b)).inter hcf (isClub_Ioi w₀)
  obtain ⟨n, hn⟩ : ∃ n, IsStationary (L ∩ {α | col (τ α) = n}) := by
    have hLs := hL.isStationary hcf
    have : L = ⋃ n, (L ∩ {α | col (τ α) = n}) := by ext; simp
    rw [this] at hLs
    exact (isStationary_iUnion_iff_of_countable hcf).1 hLs
  set S := L ∩ {α | col (τ α) = n} with hSdef
  have hSA : ∀ α ∈ S, τ α ∈ A n := fun α hα ↦ hα.2 ▸ hcolA (τ α)
  -- encoding pairs as stages
  have hTN : #(T × ℕ) ≤ #W := by
    have hW : ℵ₀ ≤ #W := by
      have h1 := Order.cof_le_cardinalMk (α := W)
      rw [hcof] at h1
      exact aleph0_lt_aleph_one.le.trans h1
    have h1 : #T ≤ #W * ℵ₀ := mk_le_mk_mul_of_mk_preimage_le ht fun α ↦
      le_aleph0_iff_set_countable.2 (hlev α).1
    rw [mul_aleph0_eq hW] at h1
    calc #(T × ℕ) = #T * ℵ₀ := by simp
      _ ≤ #W * ℵ₀ := mul_le_mul_left h1 _
      _ = #W := mul_aleph0_eq hW
  obtain ⟨code⟩ := (Cardinal.le_def _ _).1 hTN
  have hTne : Nonempty (T × ℕ) := ⟨(τ w₀, 0)⟩
  let dec : W → T × ℕ := Function.invFun code
  have hdec : ∀ p, dec (code p) = p := Function.leftInverse_invFun code.injective
  obtain ⟨γ, hγ⟩ := hdiam S hn
  -- the guessed data and the choice of `g`
  let gs : W → W → T := fun α β ↦ if h : β < α then (dec (γ α ⟨β, h⟩)).1 else τ β
  let gm : W → W → ℕ := fun α β ↦ if h : β < α then (dec (γ α ⟨β, h⟩)).2 else 0
  let Reach : (W → T) → (W → ℕ) → W → ℕ → Prop := fun σ μ α k ↦
    ∀ h < α, ∃ β < α, β ∈ S ∧ μ β ≤ k ∧ ∃ x, σ β < x ∧ x ≤ τ β ∧ x < τ α ∧ h < ht x
  have hReach : ∀ σ σ' : W → T, ∀ μ μ' : W → ℕ, ∀ α k,
      (∀ β < α, σ β = σ' β ∧ μ β = μ' β) → Reach σ μ α k → Reach σ' μ' α k := by
    intro σ σ' μ μ' α k H hR h hh
    obtain ⟨β, hβ, hS, hμ, x, hx⟩ := hR h hh
    obtain ⟨e1, e2⟩ := H β hβ
    rw [e1] at hx
    rw [e2] at hμ
    exact ⟨β, hβ, hS, hμ, x, hx⟩
  let g : W → ℕ := fun α ↦ if hk : ∃ k, Reach (gs α) (gm α) α k then Nat.find hk else 0
  -- the closed sets
  let F : ℕ → Set T := fun k ↦ τ '' {α | α ∈ S ∧ k ≤ g α}
  have hFc : ∀ k, IsClosed (F k) := fun k ↦ isClosed_of_subset_antichain htop (hA n)
    (by rintro _ ⟨α, hα, rfl⟩; exact hSA α hα.1)
  have hFa : Antitone F := fun a b hab ↦ image_mono fun α hα ↦ ⟨hα.1, hab.trans hα.2⟩
  have hF : ⋂ k, F k = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
    obtain ⟨α, -, rfl⟩ := mem_iInter.1 hy 0
    obtain ⟨α', hα', hαα⟩ := mem_iInter.1 hy (g α + 1)
    obtain rfl := hτinj hαα
    exact Nat.not_succ_le_self _ hα'.2
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := hCP.exists_open_iInter_closure_eq_empty hFc hFa hF
  -- the data `s`, `m`
  have hdata : ∀ α, ∃ p : T × ℕ, α ∈ S → p.1 < τ α ∧
      {x | p.1 < x ∧ x ≤ τ α} ⊆ G (g α) ∩ (closure (G p.2))ᶜ := by
    intro α
    by_cases hα : α ∈ S
    · have hmem : τ α ∈ G (g α) := hFG _ ⟨α, ⟨hα, le_rfl⟩, rfl⟩
      obtain ⟨k, hk⟩ : ∃ k, τ α ∉ closure (G k) := by
        by_contra! h
        exact (eq_empty_iff_forall_notMem.1 hG) (τ α) (mem_iInter.2 h)
      have hVo : IsOpen (G (g α) ∩ (closure (G k))ᶜ) :=
        (hGo _).inter isClosed_closure.isOpen_compl
      obtain ⟨s₀, hs₀, -⟩ := hpred (τ α) w₀ (by rw [hτ']; exact hα.1.2)
      obtain ⟨s, hs, hsU⟩ := ((htop _).1 hVo (τ α) ⟨hmem, hk⟩).resolve_left
        fun h ↦ h s₀ hs₀
      exact ⟨(s, k), fun _ ↦ ⟨hs, hsU⟩⟩
    · exact ⟨(τ α, 0), fun h ↦ (hα h).elim⟩
  choose p hp using hdata
  let s : W → T := fun α ↦ (p α).1
  let m : W → ℕ := fun α ↦ (p α).2
  have hP : ∀ α ∈ S, ∀ β ∈ S, m β ≤ g α → ∀ x, s α < x → x ≤ τ α → s β < x → x ≤ τ β →
      False := by
    intro α hα β hβ hmg x h1 h2 h3 h4
    have hxα := ((hp α hα).2 ⟨h1, h2⟩).1
    have hxβ := ((hp β hβ).2 ⟨h3, h4⟩).2
    exact hxβ (subset_closure (hGa hmg hxα))
  -- the stationary set of right guesses
  let fcode : W → W := fun β ↦ code (p β)
  let R : Set W := {α | α ∈ S ∧ ∀ β : Iio α, fcode β = γ α β}
  have hR : IsStationary R := hγ fcode
  have hRdata : ∀ α ∈ R, ∀ β < α, gs α β = s β ∧ gm α β = m β := by
    intro α hα β hβ
    have h := hα.2 ⟨β, hβ⟩
    have h' : dec (γ α ⟨β, hβ⟩) = p β := by rw [← h]; exact hdec _
    simp only [gs, gm, hβ, ↓reduceDIte, h', s, m, and_self]
  -- (A): at a right guess no `k` reaches up
  have hA' : ∀ α ∈ R, ∀ k, ¬ Reach s m α k := by
    intro α hα k hk
    have hk' : ∃ k, Reach (gs α) (gm α) α k :=
      ⟨k, hReach s _ m _ α k (fun β hβ ↦ ⟨(hRdata α hα β hβ).1.symm,
        (hRdata α hα β hβ).2.symm⟩) hk⟩
    have hg : g α = Nat.find hk' := by simp only [g, hk', ↓reduceDIte]
    have hRg : Reach s m α (g α) := hReach _ _ _ _ α _ (fun β hβ ↦ hRdata α hα β hβ)
      (hg ▸ Nat.find_spec hk')
    have hsα := (hp α hα.1).1
    obtain ⟨β, -, hβS, hmβ, x, h1, h2, h3, h4⟩ :=
      hRg (ht (s α)) ((hmono _ _ hsα).trans_eq (hτ' α))
    have hsx : s α < x := by
      rcases hlin (τ α) (s α) x hsα h3 with h | h
      · exact h.lt_of_ne fun e ↦ (e ▸ h4).false
      · exact absurd (hle h) h4.not_ge
    exact hP α hα.1 β hβS hmβ x hsx h3.le h1 h2
  -- (B): pressing down
  have hρ : ∀ α ∈ R, ht (s α) < α := fun α hα ↦
    (hmono _ _ (hp α hα.1).1).trans_eq (hτ' α)
  obtain ⟨β₀, hR1⟩ := exists_isStationary_preimage_singleton hcf hR hρ
  obtain ⟨m₀, hR2⟩ : ∃ m₀, IsStationary ((R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀}) ∩ m ⁻¹' {m₀}) := by
    have : R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀} =
        ⋃ k, ((R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀}) ∩ m ⁻¹' {k}) := by ext; simp
    rw [this] at hR1
    exact (isStationary_iUnion_iff_of_countable hcf).1 hR1
  set R2 := (R ∩ (fun α ↦ ht (s α)) ⁻¹' {β₀}) ∩ m ⁻¹' {m₀} with hR2def
  let N : T → Set W := fun x ↦ {β | β ∈ R2 ∧ x ≤ τ β}
  have hζ : ∀ x, ∃ z : W, ((N x).Countable → ∀ β ∈ N x, β < z) ∧
      (¬ (N x).Countable → ∃ β ∈ N x, β < z) := by
    intro x
    by_cases hc : (N x).Countable
    · obtain ⟨z, hz⟩ := exists_gt_of_countable hcof hc
      exact ⟨z, fun _ ↦ hz, fun h ↦ (h hc).elim⟩
    · obtain ⟨β, hβ⟩ : (N x).Nonempty :=
        Set.ne_empty_iff_nonempty.1 fun h ↦ hc (by rw [h]; exact Set.countable_empty)
      exact ⟨nx β, fun h ↦ (hc h).elim, fun _ ↦ ⟨β, hβ, hnx β⟩⟩
  choose ζ hζ using hζ
  have hZ : ∀ h : W, ∃ z, ∀ x, ht x = h → ζ x < z := fun h ↦ by
    obtain ⟨z, hz⟩ := exists_gt_of_countable hcof ((hlev h).1.image ζ)
    exact ⟨z, fun x hx ↦ hz _ ⟨x, hx, rfl⟩⟩
  choose Z hZ using hZ
  have hC : IsClub {a : W | ∀ b < a, a ∈ Ioi (Z b)} := IsClub.diag hcf fun b ↦ isClub_Ioi (Z b)
  obtain ⟨α, hαR2, hαC⟩ := hR2 hC
  have hαR : α ∈ R := hαR2.1.1
  have hαS : α ∈ S := hαR.1
  have hβ₀ : β₀ < α := by
    have : ht (s α) = β₀ := hαR2.1.2
    rw [← this]; exact hρ α hαR
  refine hA' α hαR m₀ fun h hh ↦ ?_
  have hmax : max h β₀ < α := max_lt hh hβ₀
  set h' := nx (max h β₀)
  have hh' : h' < α := hαS.1.1 _ hmax
  have hhh' : h < h' := (le_max_left _ _).trans_lt (hnx _)
  have hβ₀h' : β₀ < h' := (le_max_right _ _).trans_lt (hnx _)
  obtain ⟨x, hxα, hxh⟩ := hpred (τ α) h' (by rw [hτ']; exact hh')
  have hαN : α ∈ N x := ⟨hαR2, hxα.le⟩
  have hζZ : ζ x < Z h' := hZ h' x hxh
  have hZα : Z h' < α := hαC h' hh'
  by_cases hc : (N x).Countable
  · exact absurd ((hζ x).1 hc α hαN) (hζZ.trans hZα).not_gt
  obtain ⟨β, ⟨hβR2, hxβ⟩, hβz⟩ := (hζ x).2 hc
  have hβα : β < α := hβz.trans (hζZ.trans hZα)
  have hβS : β ∈ S := hβR2.1.1.1
  have hsβ : ht (s β) = β₀ := hβR2.1.2
  have hmβ : m β = m₀ := hβR2.2
  have hsβτ := (hp β hβS).1
  have hsx : s β < x := by
    rcases hxβ.lt_or_eq with hlt | heq
    · rcases hlin (τ β) (s β) x hsβτ hlt with h1 | h1
      · exact h1.lt_of_ne fun e ↦ by rw [← e, hsβ] at hxh; exact hβ₀h'.ne hxh
      · exact absurd (hle h1) (by rw [hsβ, hxh]; exact hβ₀h'.not_ge)
    · exact heq ▸ hsβτ
  exact ⟨β, hβα, hβS, hmβ.le, x, hsx, hxβ, hxα, hxh ▸ hhh'⟩

section AlephOne

open OrdinalCombinatorics

/-- The stages of `ℵ₁`, the index type of `♢` for stationary systems at `ℵ₁`. -/
abbrev Stage := (ℵ₁ : Cardinal.{0}).ord.ToType

private instance : IsRegularCardinalOrder Stage :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]⟩

private instance : NoMaxOrder Stage := by
  have hlim : Order.IsSuccLimit (ℵ₁ : Cardinal.{0}).ord :=
    Cardinal.isSuccLimit_ord aleph0_lt_aleph_one.le
  refine ⟨fun a ↦ ?_⟩
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm a : Ordinal.{0})
  have ho : o < (ℵ₁ : Cardinal.{0}).ord := (Ordinal.ToType.mk.symm a).property
  refine ⟨Ordinal.ToType.mk ⟨Order.succ o, hlim.succ_lt ho⟩, ?_⟩
  rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
  exact Subtype.mk_lt_mk.2 (Order.lt_succ o)

private theorem cof_stage : Order.cof Stage = ℵ₁ := by
  rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord]

/-- `♢` for stationary systems at `ℵ₁` gives `♢_S` for functions for every stationary `S`: apply
it to the constant system with value `S`. -/
theorem diamondOn_of_diamondStat (h : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{0}))
    (S : Set Stage) (hS : IsStationary S) : DiamondOn S := by
  obtain ⟨g, hg⟩ := h (fun _ ↦ S) ⟨fun _ ↦ hS, fun _ _ _ _ ↦ Iff.rfl⟩
  exact ⟨g, hg⟩

/-- The order isomorphism between `OmegaOne` and the stages of `ℵ₁`. -/
private def omegaOneIso : OmegaOne ≃o Stage :=
  OmegaOne.mk.symm.trans <|
    ({ toFun := fun x ↦ ⟨x.val, by simp [Cardinal.ord_aleph]⟩
       invFun := fun x ↦ ⟨x.val, by simpa [Cardinal.ord_aleph] using x.property⟩
       left_inv := fun _ ↦ rfl
       right_inv := fun _ ↦ rfl
       map_rel_iff' := Iff.rfl } :
      Iio (ω₁ : Ordinal.{0}) ≃o Iio (ℵ₁ : Cardinal.{0}).ord).trans Ordinal.ToType.mk

/-- **Watson's theorem.** Under `♢` for stationary systems, a special `ω₁`-tree with countable
nonempty levels (heights in `OmegaOne`) is not countably paracompact in the tree topology. -/
theorem not_countablyParacompactSpace_of_diamondStat (h : DiamondForStationarySystems)
    {T : Type} [PartialOrder T] [TopologicalSpace T] (ht : T → OmegaOne)
    (hmono : ∀ s t : T, s < t → ht s < ht t)
    (hpred : ∀ (t : T) (β : OmegaOne), β < ht t → ∃ s < t, ht s = β)
    (hlin : ∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a)
    (hlev : ∀ α : OmegaOne, (ht ⁻¹' {α}).Countable ∧ (ht ⁻¹' {α}).Nonempty)
    (hspec : ∃ A : ℕ → Set T, (⋃ n, A n = Set.univ) ∧ ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y)
    (htop : ∀ U : Set T, IsOpen U ↔
      ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U) :
    ¬ TopologyByExample.CountablyParacompactSpace T := by
  let e := omegaOneIso
  have hpre : ∀ α : Stage, (e ∘ ht) ⁻¹' {α} = ht ⁻¹' {e.symm α} := fun α ↦ by
    ext t; simp [e, OrderIso.eq_symm_apply]
  refine not_countablyParacompactSpace_of_diamondOn cof_stage (e ∘ ht)
    (fun s t hst ↦ e.strictMono (hmono s t hst)) (fun t β hβ ↦ ?_) hlin
    (fun α ↦ hpre α ▸ hlev (e.symm α)) hspec htop
    (diamondOn_of_diamondStat (h _ aleph0_lt_aleph_one isRegular_aleph_one))
  obtain ⟨s, hs, hsβ⟩ := hpred t (e.symm β) (by
    rw [← e.lt_iff_lt, OrderIso.apply_symm_apply]; exact hβ)
  exact ⟨s, hs, by simp [hsβ]⟩

end AlephOne

end TopologyByExample.SpecialAronszajn
