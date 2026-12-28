/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular

/-!
# Collectionwise Hausdorffness of normal spaces of character at most `ℵ₁`

Under Fleissner's diamond for stationary systems and the generalized continuum hypothesis, every
closed discrete set of points in a normal `T₁` space whose points have neighbourhood bases of
size at most `ℵ₁` can be separated by pairwise disjoint open sets.

The library proves this for first countable spaces, following Tall's account
(`TopologyByExample.Theorems.TinyBundle071` and
`TopologyByExample.Theorems.FirstCountableNormalCwhSingular`, by David R. MacIver). The proofs
here are adapted from those files: the neighbourhood bases are indexed by a set `W` of size at
most `ℵ₁` in place of the natural numbers. At a singular cardinal `κ` we allow any
fixed index set of size below `κ`, by taking all level bounds at least that large.

## References

* W. G. Fleissner, *Normal Moore spaces in the constructible universe*, Proc. Amer. Math. Soc. 46
  (1974), 294–298.
* F. D. Tall, *Normality versus collectionwise normality*, in: *Handbook of Set-Theoretic
  Topology*, North-Holland, 1984, Chapter 15, Theorem 2.6 and Lemmas 2.7–2.12.

The files adapted here were written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster. The singular step was extended by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

open Set Filter Topology Cardinal Function Order

universe u

namespace TopologyByExample.OpenProblems.Resolved.CharacterCwh

open OrdinalCombinatorics CompactHausdorff FirstCountableCwh

variable {X : Type u} [TopologicalSpace X] {W : Type u}

/-- **Fleissner's step at a regular cardinal.** -/
private theorem isPointSeparated_of_regular [Nonempty W] (hW : #W ≤ ℵ₁) {M : X → W → Set X}
    (hMo : ∀ x w, IsOpen (M x w)) (hMx : ∀ x w, x ∈ M x w)
    (hMbase : ∀ x O, IsOpen O → x ∈ O → ∃ w, M x w ⊆ O)
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [NormalSpace X] [T2Space X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  obtain ⟨eN⟩ : Nonempty (W ↪ I) := (Cardinal.le_def _ _).1 <| hIcard ▸
    hW.trans (by rw [← succ_aleph0]; exact Order.succ_le_of_lt hκinf)
  let g : I → W := Function.invFun eN
  have hg : Function.Surjective g := Function.invFun_surjective eN.injective
  let pt (β : I) (h : ∃ d : D, inj d = β) : X := (h.choose : X)
  let C (β : I) : Set X := if h : ∃ d : D, inj d = β then {pt β h} else ∅
  let N (β : I) (ξ : I) : Set X :=
    if h : ∃ d : D, inj d = β then M (pt β h) (g ξ) else ∅
  have hC_inj (d : D) : C (inj d) = {(d : X)} := by
    have h : ∃ d' : D, inj d' = inj d := ⟨d, rfl⟩
    simp only [C, h, ↓reduceDIte, pt]
    rw [inj.injective h.choose_spec]
  have hCc (β : I) : IsCompact (C β) := by
    dsimp only [C]; split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  have hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂) := by
    intro β₁ β₂ hne
    dsimp only [C]
    split_ifs with h₁ h₂
    · refine disjoint_singleton.2 fun heq ↦ hne ?_
      rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
    all_goals simp
  have hCD (β : I) : C β ⊆ D := by
    dsimp only [C]; split_ifs with h
    · exact singleton_subset_iff.2 h.choose.property
    · exact empty_subset _
  have hCdisc := discrete_family_of_subset hDc hDd hCD hCdisj
  have hNo (β ξ : I) : IsOpen (N β ξ) := by
    dsimp only [N]; split_ifs
    · exact hMo _ _
    · exact isOpen_empty
  have hCN (β ξ : I) : C β ⊆ N β ξ := by
    dsimp only [C, N]; split_ifs with h
    · exact singleton_subset_iff.2 (hMx _ _)
    · exact empty_subset _
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O := by
    intro β O hO hCO
    by_cases h : ∃ d : D, inj d = β
    · have hCe : C β = {pt β h} := dite_eq_left h
      have hy : pt β h ∈ O := hCO (hCe ▸ mem_singleton _)
      obtain ⟨n, hn⟩ := hMbase _ O hO hy
      obtain ⟨ξ, rfl⟩ := hg n
      have hNe : N β ξ = M (pt β h) (g ξ) := dite_eq_left h
      exact ⟨ξ, hNe ▸ hn⟩
    · have hNe : N β (Classical.arbitrary I) = ∅ := dite_eq_right h
      exact ⟨Classical.arbitrary I, hNe ▸ empty_subset O⟩
  have h_lt' : ∀ s : Set I, #s < κ →
      ∃ P : s → Set X, (∀ β, IsOpen (P β)) ∧ (∀ β, C β.val ⊆ P β) ∧
        Pairwise fun β₁ β₂ ↦ Disjoint (P β₁) (P β₂) := by
    intro s hs
    let D' : Set X := Subtype.val '' (inj ⁻¹' s)
    have hD'D : D' ⊆ D := by rintro _ ⟨d, -, rfl⟩; exact d.property
    have hD'card : #D' < κ :=
      (Cardinal.mk_image_le.trans (Cardinal.mk_preimage_of_injective _ _ inj.injective)).trans_lt hs
    obtain ⟨U, hU, hUdisj⟩ :=
      h_lt D' (isClosed_of_subset_of_isDiscrete hDc hDd hD'D) (hDd.mono hD'D) hD'card
    have hmem (β : s) (h : ∃ d : D, inj d = β.val) : pt β.val h ∈ D' :=
      ⟨h.choose, show inj h.choose ∈ s by rw [h.choose_spec]; exact β.property, rfl⟩
    refine ⟨fun β ↦ if h : ∃ d : D, inj d = β.val then U (pt β.val h) else ∅,
      fun β ↦ ?_, fun β ↦ ?_, fun β₁ β₂ hne ↦ ?_⟩
    · dsimp only; split_ifs with h
      · exact (hU _ (hmem β h)).1
      · exact isOpen_empty
    · dsimp only [C]; split_ifs with h
      · exact singleton_subset_iff.2 (hU _ (hmem β h)).2
      · exact empty_subset _
    · dsimp only; split_ifs with h₁ h₂
      · refine hUdisj (hmem β₁ h₁) (hmem β₂ h₂) fun heq ↦ hne (Subtype.ext ?_)
        rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
      all_goals simp
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnCompact_regular_stationary_contradiction hκinf hreg hdiam
      hCc hCdisj hCdisc hNbase hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf h_lt' hNo hCN hpnot
    refine isPointSeparated_of_subtype (U := fun d ↦ O (inj d)) (fun d ↦ ⟨hOo _, ?_⟩)
      fun a b hab ↦ hOdisj (inj.injective.ne hab)
    exact hCO (inj d) (by rw [hC_inj]; rfl)

section Thin

variable {Λ : Type u} [LinearOrder Λ] (N : X → W → Set X)

/-- The union of the neighbourhoods `N z (f z)` of the points `z ∈ S` of level `ℓ z < ξ`. -/
private def lowUnion (S : Set X) (ℓ : X → Λ) (f : X → W) (ξ : Λ) : Set X :=
  ⋃ z ∈ S, ⋃ (_ : ℓ z < ξ), N z (f z)

/-- The points of `S` of level at least `ξ` lying in the closure of `lowUnion N S ℓ f ξ`. -/
private def excess (S : Set X) (ℓ : X → Λ) (f : X → W) (ξ : Λ) : Set X :=
  {y | y ∈ S ∧ ξ ≤ ℓ y ∧ y ∈ closure (lowUnion N S ℓ f ξ)}

/-- **Thin assignments exist** (Tall, Lemma 2.12). Let `S` be a set all of whose subsets are
closed in a normal space, with levels `ℓ` in a well-order `Λ` such that fewer than `c ζ` points lie
below each level `ζ`, where `2 ^ c ζ = (c ζ)⁺`. Then some assignment `f` of basic neighbourhoods is
thin: for every `ξ`, at most `c ξ` points of level `≥ ξ` lie in the closure of the neighbourhoods
assigned to the points below `ξ`. -/
private theorem exists_thin [Nonempty W] [NormalSpace X] [WellFoundedLT Λ] (c : Λ → Cardinal.{u})
    (hNbase : ∀ x O, IsOpen O → x ∈ O → ∃ n, N x n ⊆ O)
    (hWc : ∀ ζ, #W ≤ c ζ) {S : Set X} (hScl : ∀ t ⊆ S, IsClosed t) {ℓ : X → Λ}
    (hrank : ∀ ζ, #{z | z ∈ S ∧ ℓ z < ζ} ≤ c ζ) (hc0 : ∀ ζ, ℵ₀ ≤ c ζ) (hΛ : ∀ ζ, #Λ ≤ c ζ)
    (hgch : ∀ ζ, 2 ^ c ζ = Order.succ (c ζ)) :
    ∃ f : X → W, ∀ ξ, #(excess N S ℓ f ξ) ≤ c ξ := by
  classical
  let Tk (ξ : Λ) : Type u := {z : X // z ∈ S ∧ ℓ z < ξ}
  let Task : Type u := Σ ξ : Λ, (Tk ξ → W)
  let Wt (t : Task) : Set X := ⋃ z : Tk t.fst, N z.val (t.snd z)
  let Et (t : Task) : Set X := {y | y ∈ S ∧ t.fst ≤ ℓ y ∧ y ∈ closure (Wt t)}
  let Big : Type u := {t : Task // c t.fst < #(Et t)}
  have hTk (ξ : Λ) : #(Tk ξ → W) ≤ Order.succ (c ξ) := by
    rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    calc #W ^ #(Tk ξ) ≤ (2 ^ c ξ) ^ c ξ :=
          (Cardinal.power_le_power_right ((hWc ξ).trans (Cardinal.cantor _).le)).trans
            (Cardinal.power_le_power_left (Cardinal.power_ne_zero _ two_ne_zero) (hrank ξ))
      _ = 2 ^ c ξ := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self (hc0 ξ)]
      _ = Order.succ (c ξ) := hgch ξ
  have hcount (P : Λ → Prop) (a : Cardinal.{u}) (h : ∀ ξ, P ξ → Order.succ (c ξ) ≤ a) :
      #{b : Big // P b.val.fst} ≤ #{ξ // P ξ} * a := by
    refine (Cardinal.mk_le_of_injective (f := fun b : {b : Big // P b.val.fst} ↦
      (⟨b.val.val, b.property⟩ : {t : Task // P t.fst})) fun b₁ b₂ h ↦ ?_).trans
      (mk_sigma_subtype_le _ P fun ξ hξ ↦ (hTk ξ).trans (h ξ hξ))
    have h' := Subtype.ext_iff.1 h
    exact Subtype.ext (Subtype.ext h')
  have hlt (b : Big) : #{b' : Big // c b'.val.fst < c b.val.fst} ≤ c b.val.fst :=
    (hcount (fun ξ ↦ c ξ < c b.val.fst) _ fun ξ hξ ↦ Order.succ_le_of_lt hξ).trans
      ((mul_le_mul_left (Cardinal.mk_subtype_le _ |>.trans (hΛ _)) _).trans_eq
        (Cardinal.mul_eq_self (hc0 _)))
  have heq (ν : Cardinal.{u}) : #{b' : Big // c b'.val.fst = ν} ≤ Order.succ ν := by
    refine (hcount (fun ξ ↦ c ξ = ν) _ fun ξ hξ ↦ by rw [hξ]).trans ?_
    rcases isEmpty_or_nonempty {ξ // c ξ = ν} with he | ⟨⟨ξ, hξ⟩⟩
    · simp
    · have hν : ℵ₀ ≤ Order.succ ν := (hξ ▸ hc0 ξ).trans (Order.le_succ ν)
      calc #{ξ // c ξ = ν} * Order.succ ν ≤ Order.succ ν * Order.succ ν :=
            mul_le_mul_left ((Cardinal.mk_subtype_le _).trans ((hΛ ξ).trans
              (hξ ▸ Order.le_succ ν))) _
        _ = Order.succ ν := Cardinal.mul_eq_self hν
  obtain ⟨δ, hδinj, hδmem⟩ := exists_injective_mem_of_levels (T := Big)
    (fun b ↦ c b.val.fst) (fun b ↦ Et b.val) (fun b ↦ hc0 _) (fun b ↦ b.property) hlt heq
  have hle (b : Big) : b.val.fst ≤ ℓ (δ b) := (hδmem b).2.1
  have wfℓ : WellFounded fun a b : X ↦ ℓ a < ℓ b := InvImage.wf ℓ wellFounded_lt
  let recCol (y : X) (prev : ∀ z, ℓ z < ℓ y → Bool) : Bool :=
    if h : ∃ b : Big, δ b = y then
      decide (y ∈ closure (⋃ (z : Tk h.choose.val.fst)
        (_ : prev z.val (lt_of_lt_of_le z.property.2
          ((hle h.choose).trans_eq (congrArg ℓ h.choose_spec))) = false),
        N z.val (h.choose.val.snd z)))
    else false
  let col : X → Bool := wfℓ.fix recCol
  have hcol_eq (y : X) : col y = recCol y (fun z _ ↦ col z) := wfℓ.fix_eq recCol y
  let WH (b : Big) : Set X := ⋃ (z : Tk b.val.fst) (_ : col z.val = false), N z.val (b.val.snd z)
  let WK (b : Big) : Set X := ⋃ (z : Tk b.val.fst) (_ : col z.val = true), N z.val (b.val.snd z)
  have hcolδ (b : Big) : col (δ b) = decide (δ b ∈ closure (WH b)) := by
    have hex : ∃ b', δ b' = δ b := ⟨b, rfl⟩
    have hb : hex.choose = b := hδinj hex.choose_spec
    rw [hcol_eq]
    simp only [recCol, dite_eq_left hex]
    have key : ∀ b₁ b₂ : Big, b₁ = b₂ →
        (⋃ (z : Tk b₁.val.fst) (_ : col z.val = false), N z.val (b₁.val.snd z)) = WH b₂ := by
      rintro _ _ rfl; rfl
    rw [key _ _ hb]
  have hsplit (b : Big) : Wt b.val = WH b ∪ WK b := by
    ext y
    simp only [Wt, WH, WK, mem_iUnion, mem_union, exists_prop]
    constructor
    · rintro ⟨z, hy⟩
      cases hc : col z.val
      · exact Or.inl ⟨z, hc, hy⟩
      · exact Or.inr ⟨z, hc, hy⟩
    · rintro (⟨z, _, hy⟩ | ⟨z, _, hy⟩) <;> exact ⟨z, hy⟩
  let H : Set X := {y | y ∈ S ∧ col y = false}
  let K : Set X := {y | y ∈ S ∧ col y = true}
  have hHK : Disjoint H K := disjoint_left.2 fun y hH hK ↦ Bool.false_ne_true (hH.2.symm.trans hK.2)
  obtain ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩ :=
    normal_separation (hScl H fun _ h ↦ h.1) (hScl K fun _ h ↦ h.1) hHK
  let Ucol (b : Bool) : Set X := if b then V else U
  have hUcol (z : X) (hz : z ∈ S) : IsOpen (Ucol (col z)) ∧ z ∈ Ucol (col z) := by
    cases hc : col z
    · exact ⟨hUo, hHU ⟨hz, hc⟩⟩
    · exact ⟨hVo, hKV ⟨hz, hc⟩⟩
  have hfex (z : X) (hz : z ∈ S) : ∃ n, N z n ⊆ Ucol (col z) :=
    hNbase z _ (hUcol z hz).1 (hUcol z hz).2
  let f (z : X) : W := if hz : z ∈ S then (hfex z hz).choose else Classical.arbitrary W
  have hf (z : X) (hz : z ∈ S) : N z (f z) ⊆ Ucol (col z) := by
    simp only [f, dite_eq_left hz]
    exact (hfex z hz).choose_spec
  refine ⟨f, fun ξ ↦ le_of_not_gt fun hξ ↦ ?_⟩
  let t : Task := ⟨ξ, fun z ↦ f z.val⟩
  have hW : Wt t = lowUnion N S ℓ f ξ := by
    ext y
    simp only [Wt, lowUnion, t, Tk, mem_iUnion, exists_prop, Subtype.exists]
    constructor
    · rintro ⟨z, ⟨hzS, hzξ⟩, hy⟩; exact ⟨z, hzS, hzξ, hy⟩
    · rintro ⟨z, hzS, hzξ, hy⟩; exact ⟨z, ⟨hzS, hzξ⟩, hy⟩
  have hE : Et t = excess N S ℓ f ξ := by simp only [Et, excess, hW]; rfl
  let b : Big := ⟨t, by rw [hE]; exact hξ⟩
  have hy : δ b ∈ Et t := hδmem b
  have hcl : δ b ∈ closure (WH b) ∪ closure (WK b) := by
    rw [← closure_union, ← hsplit b]; exact hy.2.2
  cases hc : col (δ b)
  · have hnot : δ b ∉ closure (WH b) := by
      have := hcolδ b; rw [hc] at this
      exact of_decide_eq_false this.symm
    have hK' := hcl.resolve_left hnot
    obtain ⟨w, hwU, hwK⟩ := mem_closure_iff.1 hK' U hUo (hHU ⟨hy.1, hc⟩)
    obtain ⟨z, hzc, hwz⟩ := mem_iUnion₂.1 hwK
    have hwV : w ∈ V := by
      have := hf z.val z.property.1 hwz
      simpa only [Ucol, hzc, ite_true] using this
    exact disjoint_left.1 hUV hwU hwV
  · have hH' : δ b ∈ closure (WH b) := by
      have := hcolδ b; rw [hc] at this
      exact of_decide_eq_true this.symm
    obtain ⟨w, hwV, hwH⟩ := mem_closure_iff.1 hH' V hVo (hKV ⟨hy.1, hc⟩)
    obtain ⟨z, hzc, hwz⟩ := mem_iUnion₂.1 hwH
    have hwU : w ∈ U := by
      have := hf z.val z.property.1 hwz
      simpa only [Ucol, hzc, Bool.false_eq_true, ite_false] using this
    exact disjoint_left.1 hUV hwU hwV

/-- **Lowering the levels.** Given a thin assignment `f`, the points of the excess sets
`excess N S ℓ f ξ` can be given new levels, each strictly below the old one, so that fewer than
`c ζ` of them lie below each level `ζ`. The new level of a point is chosen below the least `ξ`
whose excess set contains it, spreading the at most `c ξ ≤ Σ_{η < ξ} d η` points of that class
over the levels `η < ξ` with at most `d η` at each. -/
private theorem exists_lower_levels [WellFoundedLT Λ] (c d : Λ → Cardinal.{u})
    (hc0 : ∀ ζ, ℵ₀ ≤ c ζ) (hΛ : ∀ ζ, #Λ ≤ c ζ) (hd : ∀ ξ ζ, ξ < ζ → d ξ ≤ c ζ)
    (hcap : ∀ ζ, (Iio ζ).Nonempty → c ζ ≤ sum fun ξ : Iio ζ ↦ d ξ)
    {S : Set X} {ℓ : X → Λ} {f : X → W} (hthin : ∀ ξ, #(excess N S ℓ f ξ) ≤ c ξ) :
    ∃ ℓ' : X → Λ, (∀ ζ, #{z | z ∈ (⋃ ξ, excess N S ℓ f ξ) ∧ ℓ' z < ζ} ≤ c ζ) ∧
      ∀ y ∈ ⋃ ξ, excess N S ℓ f ξ, ℓ' y < ℓ y := by
  classical
  let E := excess N S ℓ f
  let Q (ξ : Λ) : Type u := (d ξ).out
  let P (ζ : Λ) : Set X := {y | y ∈ E ζ ∧ ∀ ξ, y ∈ E ξ → ζ ≤ ξ}
  have hPemb (ζ : Λ) : Nonempty (P ζ ↪ Σ ξ : Iio ζ, Q ξ) := by
    rw [← Cardinal.le_def, Cardinal.mk_sigma]
    simp only [Q, Cardinal.mk_out]
    rcases (P ζ).eq_empty_or_nonempty with h | ⟨y, hy⟩
    · rw [h]; simp
    · have hne : (Iio ζ).Nonempty := by
        obtain ⟨-, -, hcl⟩ := hy.1
        obtain ⟨w, hw⟩ := closure_nonempty_iff.1 ⟨y, hcl⟩
        simp only [lowUnion, mem_iUnion, exists_prop] at hw
        obtain ⟨z, -, hz, -⟩ := hw
        exact ⟨ℓ z, hz⟩
      exact (Cardinal.mk_le_mk_of_subset (show P ζ ⊆ E ζ from fun y hy ↦ hy.1)).trans
        ((hthin ζ).trans (hcap ζ hne))
  let emb (ζ : Λ) : P ζ ↪ Σ ξ : Iio ζ, Q ξ := (hPemb ζ).some
  have hzetaP (y : X) (h : ∃ ξ, y ∈ E ξ) : y ∈ P (WellFoundedLT.min {ξ : Λ | y ∈ E ξ} h) :=
    ⟨wellFounded_lt.min_mem {ξ : Λ | y ∈ E ξ} h,
      fun _ hξ ↦ WellFoundedLT.min_le (s := {ξ : Λ | y ∈ E ξ}) hξ⟩
  let ℓ' (y : X) : Λ :=
    if h : ∃ ξ, y ∈ E ξ then (emb _ ⟨y, hzetaP y h⟩).fst.val else ℓ y
  have hℓ' (ζ : Λ) (y : X) (hy : y ∈ P ζ) : ℓ' y = (emb ζ ⟨y, hy⟩).fst.val := by
    have h : ∃ ξ, y ∈ E ξ := ⟨ζ, hy.1⟩
    have hz : WellFoundedLT.min {ξ : Λ | y ∈ E ξ} h = ζ :=
      le_antisymm (WellFoundedLT.min_le (s := {ξ : Λ | y ∈ E ξ}) hy.1)
        (hy.2 _ (wellFounded_lt.min_mem {ξ : Λ | y ∈ E ξ} h))
    have key : ∀ (ζ₁ ζ₂ : Λ) (_ : ζ₁ = ζ₂) (p₁ : y ∈ P ζ₁) (p₂ : y ∈ P ζ₂),
        (emb ζ₁ ⟨y, p₁⟩).fst.val = (emb ζ₂ ⟨y, p₂⟩).fst.val := by
      rintro _ _ rfl _ _; rfl
    simp only [ℓ', dite_eq_left h]
    exact key _ _ hz _ _
  refine ⟨ℓ', fun ζ ↦ ?_, fun y hy ↦ ?_⟩
  · have hsub : {z | z ∈ (⋃ ξ, E ξ) ∧ ℓ' z < ζ} ⊆ ⋃ ζ' : Λ, {z | z ∈ P ζ' ∧ ℓ' z < ζ} := by
      rintro z ⟨hz, hzζ⟩
      have h : ∃ ξ, z ∈ E ξ := mem_iUnion.1 hz
      exact mem_iUnion.2 ⟨_, hzetaP z h, hzζ⟩
    have hpiece (ζ' : Λ) : #{z | z ∈ P ζ' ∧ ℓ' z < ζ} ≤ #Λ * c ζ := by
      have hinj : Injective fun z : {z | z ∈ P ζ' ∧ ℓ' z < ζ} ↦
          (⟨emb ζ' ⟨z.val, z.property.1⟩, by
            rw [← hℓ' ζ' z.val z.property.1]; exact z.property.2⟩ :
            {p : Σ ξ : Iio ζ', Q ξ // p.fst.val < ζ}) := by
        intro z₁ z₂ h
        have h' := (emb ζ').injective (Subtype.ext_iff.1 h)
        have h'' := Subtype.ext_iff.1 h'
        exact Subtype.ext h''
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      refine (mk_sigma_subtype_le (fun ξ : Iio ζ' ↦ Q ξ) (fun ξ ↦ ξ.val < ζ)
        fun ξ hξ ↦ by simp only [Q, Cardinal.mk_out]; exact hd _ _ hξ).trans ?_
      exact mul_le_mul_left ((Cardinal.mk_subtype_le _).trans (Cardinal.mk_set_le _)) _
    calc #{z | z ∈ (⋃ ξ, E ξ) ∧ ℓ' z < ζ}
        ≤ #(⋃ ζ' : Λ, {z | z ∈ P ζ' ∧ ℓ' z < ζ}) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ sum fun ζ' : Λ ↦ #{z | z ∈ P ζ' ∧ ℓ' z < ζ} := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #Λ * (#Λ * c ζ) := sum_le_mk_mul hpiece
      _ ≤ c ζ * (c ζ * c ζ) := mul_le_mul' (hΛ ζ) (mul_le_mul_left (hΛ ζ) _)
      _ = c ζ := by rw [Cardinal.mul_eq_self (hc0 ζ), Cardinal.mul_eq_self (hc0 ζ)]
  · have h : ∃ ξ, y ∈ E ξ := mem_iUnion.1 hy
    have hP := hzetaP y h
    rw [hℓ' _ y hP]
    exact lt_of_lt_of_le (emb _ ⟨y, hP⟩).fst.property hP.1.2.1

end Thin

/-- At a singular cardinal of uncountable cofinality, the GCH step works for any
uniform bound on local base sizes strictly below the cardinal. -/
public theorem isPointSeparated_of_singular [Nonempty W] {N : X → W → Set X}
    (hNo : ∀ x w, IsOpen (N x w)) (hNmem : ∀ x w, x ∈ N x w)
    (hNbase : ∀ x O, IsOpen O → x ∈ O → ∃ w, N x w ⊆ O)
    (hgch : ∀ μ : Cardinal.{u}, ℵ₀ ≤ μ → 2 ^ μ = Order.succ μ)
    {κ : Cardinal.{u}} (hsg : κ.IsSingular) (hcof : ℵ₀ < κ.ord.cof) (hW : #W < κ)
    [NormalSpace X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {Y : Set X} (hYc : IsClosed Y) (hYd : IsDiscrete Y) (hY : #Y ≤ κ) : IsPointSeparated Y := by
  classical
  -- Levels: the well-order `Λ` of type `θ = cf κ`, and the cardinals `c ζ`.
  let θ : Cardinal.{u} := κ.ord.cof
  let Λ : Type u := θ.ord.ToType
  have hΛcard : #Λ = θ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hθκ : θ < κ := hsg.cof_ord_lt
  have : NoMaxOrder Λ := CompactHausdorff.noMaxOrder_ord_toType_wf hcof.le
  have : Nonempty Λ := Cardinal.mk_ne_zero_iff.1 (hΛcard ▸ (aleph0_pos.trans hcof).ne')
  let I : Type u := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq I
  rw [Ordinal.cof_toType] at hscard
  obtain ⟨eΛ⟩ : Nonempty (Λ ≃ s) := Cardinal.eq.1 (hΛcard.trans hscard.symm)
  let g (ξ : Λ) : I := (eΛ ξ).val
  let m (ξ : Λ) : Cardinal.{u} := #(Iic (g ξ))
  have hm (ξ : Λ) : m ξ < κ := CompactHausdorff.mk_Iic_ord_lt_wf hsg.aleph0_le _
  let μ := θ ⊔ #W
  let c (ζ : Λ) : Cardinal.{u} := μ ⊔ ⨆ ξ : Iio ζ, m ξ
  let d (ξ : Λ) : Cardinal.{u} := μ ⊔ m ξ
  have hθ (ζ : Λ) : θ ≤ c ζ := (le_sup_left : θ ≤ μ).trans le_sup_left
  have hc0 (ζ : Λ) : ℵ₀ ≤ c ζ := hcof.le.trans (hθ ζ)
  have hΛ (ζ : Λ) : #Λ ≤ c ζ := hΛcard.le.trans (hθ ζ)
  have hbdd (ζ : Λ) : BddAbove (range fun ξ : Iio ζ ↦ m ξ) :=
    Cardinal.bddAbove_of_small
  have hmc (ξ ζ : Λ) (h : ξ < ζ) : m ξ ≤ c ζ :=
    (le_ciSup (hbdd ζ) ⟨ξ, h⟩).trans le_sup_right
  have hd (ξ ζ : Λ) (h : ξ < ζ) : d ξ ≤ c ζ := sup_le le_sup_left (hmc ξ ζ h)
  have hcap (ζ : Λ) (hne : (Iio ζ).Nonempty) : c ζ ≤ sum fun ξ : Iio ζ ↦ d ξ := by
    obtain ⟨ξ₀, hξ₀⟩ := hne
    refine sup_le ((le_sup_left : μ ≤ d ξ₀).trans
      (Cardinal.le_sum (fun ξ : Iio ζ ↦ d ξ) ⟨ξ₀, hξ₀⟩)) ?_
    exact ciSup_le' fun ξ ↦ (le_sup_right : m ξ ≤ d ξ).trans (Cardinal.le_sum _ ξ)
  have hgch' (ζ : Λ) : 2 ^ c ζ = Order.succ (c ζ) := hgch _ (hc0 ζ)
  have hblock (ξ : Λ) : ∃ ζ, ξ < ζ ∧ c ζ < κ := by
    obtain ⟨ζ, hζ⟩ := exists_gt ξ
    refine ⟨ζ, hζ, sup_lt_iff.2 ⟨sup_lt_iff.mpr ⟨hθκ, hW⟩, ?_⟩⟩
    exact Cardinal.iSup_lt_of_lt_cof_ord (CompactHausdorff.mk_Iio_ord_lt_wf ζ) fun ξ ↦ hm ξ
  have hWc (ζ : Λ) : #W ≤ c ζ := (le_sup_right : #W ≤ μ).trans le_sup_left
  have hScl (t : Set X) (ht : t ⊆ Y) : IsClosed t := isClosed_of_subset_of_isDiscrete hYc hYd ht
  -- The starting levels.
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hY : #Y ≤ #I)
  have hex0 (y : Y) : ∃ ξ, inj y ≤ g ξ := by
    obtain ⟨b, hb, hle⟩ := hs (inj y)
    exact ⟨eΛ.symm ⟨b, hb⟩, by simpa [g] using hle⟩
  let ℓ0 (y : X) : Λ := if h : y ∈ Y then WellFoundedLT.min {ξ | inj ⟨y, h⟩ ≤ g ξ} (hex0 ⟨y, h⟩)
    else Classical.arbitrary Λ
  have hrank0 (ζ : Λ) : #{z | z ∈ Y ∧ ℓ0 z < ζ} ≤ c ζ := by
    have hsub : {z | z ∈ Y ∧ ℓ0 z < ζ} ⊆
        ⋃ ξ : Iio ζ, Subtype.val '' {y : Y | inj y ≤ g ξ} := by
      rintro z ⟨hz, hzζ⟩
      have hmin := wellFounded_lt.min_mem {ξ | inj ⟨z, hz⟩ ≤ g ξ} (hex0 ⟨z, hz⟩)
      simp only [ℓ0, dite_eq_left hz] at hzζ
      exact mem_iUnion.2 ⟨⟨_, hzζ⟩, ⟨z, hz⟩, hmin, rfl⟩
    have hpiece (ξ : Iio ζ) : #(Subtype.val '' {y : Y | inj y ≤ g ξ}) ≤ c ζ := by
      refine Cardinal.mk_image_le.trans ?_
      refine (Cardinal.mk_le_of_injective (f := fun y : {y : Y | inj y ≤ g ξ} ↦
        (⟨inj y.val, y.property⟩ : Iic (g ξ))) fun y₁ y₂ h ↦ ?_).trans (hmc _ _ ξ.property)
      have h' := Subtype.ext_iff.1 h
      exact Subtype.ext (inj.injective h')
    calc #{z | z ∈ Y ∧ ℓ0 z < ζ} ≤ #(⋃ ξ : Iio ζ, Subtype.val '' {y : Y | inj y ≤ g ξ}) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ sum fun ξ : Iio ζ ↦ #(Subtype.val '' {y : Y | inj y ≤ g ξ}) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #(Iio ζ) * c ζ := sum_le_mk_mul hpiece
      _ ≤ c ζ * c ζ := mul_le_mul_left ((Cardinal.mk_set_le _).trans (hΛ ζ)) _
      _ = c ζ := Cardinal.mul_eq_self (hc0 ζ)
  -- The stages.
  let Stage : Type u := {p : Set X × (X → Λ) // p.1 ⊆ Y ∧ ∀ ζ, #{z | z ∈ p.1 ∧ p.2 z < ζ} ≤ c ζ}
  have hthin (p : Stage) := exists_thin N c hNbase hWc (fun t ht ↦ hScl t (ht.trans p.property.1))
    p.property.2 hc0 hΛ hgch'
  let fS (p : Stage) : X → W := (hthin p).choose
  have hlow (p : Stage) := exists_lower_levels N c d hc0 hΛ hd hcap (hthin p).choose_spec
  let next (p : Stage) : Stage :=
    ⟨(⋃ ξ, excess N p.val.1 p.val.2 (fS p) ξ, (hlow p).choose),
      (iUnion_subset fun ξ ↦ show excess N p.val.1 p.val.2 (fS p) ξ ⊆ p.val.1 from
        fun _ hy ↦ hy.1).trans p.property.1, (hlow p).choose_spec.1⟩
  let st (i : ℕ) : Stage := next^[i] ⟨(Y, ℓ0), subset_rfl, hrank0⟩
  let S (i : ℕ) : Set X := (st i).val.1
  let ℓ (i : ℕ) : X → Λ := (st i).val.2
  let f (i : ℕ) : X → W := fS (st i)
  have hstsucc (i : ℕ) : st (i + 1) = next (st i) := Function.iterate_succ_apply' next i _
  have hSsucc (i : ℕ) : S (i + 1) = ⋃ ξ, excess N (S i) (ℓ i) (f i) ξ := by
    simp only [S, hstsucc]; rfl
  have hℓsucc (i : ℕ) (y : X) (hy : y ∈ S (i + 1)) : ℓ (i + 1) y < ℓ i y := by
    have h := (hlow (st i)).choose_spec.2 y (by rw [← hSsucc]; exact hy)
    simpa only [ℓ, hstsucc] using h
  have hSsub (i : ℕ) : S (i + 1) ⊆ S i := by
    rw [hSsucc]; exact iUnion_subset fun ξ y hy ↦ hy.1
  have hS0 : S 0 = Y := rfl
  have hSY (i : ℕ) : S i ⊆ Y := (st i).property.1
  have hthin_i (i : ℕ) (ξ : Λ) : #(excess N (S i) (ℓ i) (f i) ξ) ≤ c ξ :=
    (hthin (st i)).choose_spec ξ
  have hrank_i (i : ℕ) (ζ : Λ) : #{z | z ∈ S i ∧ ℓ i z < ζ} ≤ c ζ := (st i).property.2 ζ
  -- Every point leaves the stages.
  have hleave (y : X) : ∃ i, y ∉ S (i + 1) := by
    by_contra hall
    push Not at hall
    have hmem (i : ℕ) : y ∈ S i := by
      cases i with
      | zero => exact hSsub 0 (hall 0)
      | succ i => exact hall i
    let A : Set Λ := range fun i ↦ ℓ i y
    obtain ⟨i, hi⟩ := wellFounded_lt.min_mem A ⟨_, 0, rfl⟩
    exact wellFounded_lt.not_lt_min A ⟨i + 1, rfl⟩
      (lt_of_lt_of_eq (hℓsucc i y (hall i)) hi)
  let lev (y : X) : ℕ := Nat.find (hleave y)
  have hlevS (y : X) (hy : y ∈ Y) : y ∈ S (lev y) := by
    rcases hk : lev y with _ | k
    · exact hy
    · have := Nat.find_min (hleave y) (show k < lev y by omega)
      exact not_not.1 this
  have hlevnot (y : X) : y ∉ S (lev y + 1) := Nat.find_spec (hleave y)
  -- The pieces `{lev = i}`, separated from one another by normality.
  let Dn (i : ℕ) : Set X := {y | y ∈ Y ∧ lev y = i}
  have hDnY (i : ℕ) : Dn i ⊆ Y := fun _ hy ↦ hy.1
  have hDndisj : Pairwise fun i j ↦ Disjoint (Dn i) (Dn j) := fun i j hij ↦
    disjoint_left.2 fun y hi hj ↦ hij (hi.2.symm.trans hj.2)
  obtain ⟨V, hVo, hDV, hVdisc⟩ :=
    CompactHausdorff.normal_discrete_expansion_of_countable_union (K := Dn)
    (fun i ↦ hScl _ (hDnY i)) (discrete_family_of_subset hYc hYd hDnY hDndisj)
    (P := fun n ↦ {n}) (iUnion_eq_univ_iff.2 fun n ↦ ⟨n, rfl⟩)
    fun n ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
      fun a b hab ↦ (hab (Subtype.ext (a.property.trans b.property.symm))).elim⟩
  have hVdisj : Pairwise fun m n ↦ Disjoint (V m) (V n) := by
    intro m n hmn
    rw [disjoint_left]
    intro x hxm hxn
    obtain ⟨W, _, hxW, hsub⟩ := hVdisc x
    exact hmn (hsub ⟨x, hxm, hxW⟩ ⟨x, hxn, hxW⟩)
  -- Each point avoids the closure of the neighbourhoods of the lower levels of its piece.
  have hnotcl (y : X) (hy : y ∈ Y) :
      y ∉ closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)) := by
    intro hcl
    apply hlevnot y
    rw [hSsucc]
    exact mem_iUnion.2 ⟨ℓ (lev y) y, hlevS y hy, le_rfl, hcl⟩
  have hnsel (y : X) (hy : y ∈ Y) : ∃ n, N y n ⊆
      (closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)))ᶜ :=
    hNbase y _ isClosed_closure.isOpen_compl (hnotcl y hy)
  let nsel (y : X) : W := if hy : y ∈ Y then (hnsel y hy).choose else Classical.arbitrary W
  have hnsel' (y : X) (hy : y ∈ Y) : N y (nsel y) ⊆
      (closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)))ᶜ := by
    simp only [nsel, dite_eq_left hy]; exact (hnsel y hy).choose_spec
  -- The blocks, separated by the induction hypothesis.
  let Blk (i : ℕ) (ξ : Λ) : Set X := {y | y ∈ Y ∧ lev y = i ∧ ℓ i y = ξ}
  have hBlkY (i : ℕ) (ξ : Λ) : Blk i ξ ⊆ Y := fun _ hy ↦ hy.1
  have hBlk (i : ℕ) (ξ : Λ) : IsPointSeparated (Blk i ξ) := by
    obtain ⟨ζ, hξζ, hζκ⟩ := hblock ξ
    refine h_lt _ (hScl _ (hBlkY i ξ)) (hYd.mono (hBlkY i ξ)) ?_
    refine lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset ?_) ((hrank_i i ζ).trans_lt hζκ)
    rintro y ⟨hy, hlev, hℓ⟩
    exact ⟨hlev ▸ hlevS y hy, hℓ ▸ hξζ⟩
  choose sep hsep hsepdisj using hBlk
  refine ⟨fun y ↦ N y (f (lev y) y) ∩ N y (nsel y) ∩ sep (lev y) (ℓ (lev y) y) y ∩ V (lev y),
    fun y hy ↦ ?_, fun y hy y' hy' hne ↦ ?_⟩
  · have hyB : y ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy, rfl, rfl⟩
    exact ⟨(((hNo _ _).inter (hNo _ _)).inter (hsep _ _ y hyB).1).inter (hVo _),
      ⟨⟨hNmem _ _, hNmem _ _⟩, (hsep _ _ y hyB).2⟩, hDV _ ⟨hy, rfl⟩⟩
  · simp only [Function.onFun]
    by_cases hl : lev y = lev y'
    · -- The same piece: compare the levels.
      have hcross : ∀ a ∈ Y, ∀ b ∈ Y, lev a = lev b → ℓ (lev a) a < ℓ (lev a) b →
          Disjoint (N a (f (lev a) a)) (N b (nsel b)) := by
        intro a ha b hb hab hlt
        have hsub : N a (f (lev a) a) ⊆
            closure (lowUnion N (S (lev b)) (ℓ (lev b)) (f (lev b)) (ℓ (lev b) b)) := by
          rw [← hab]
          refine subset_closure.trans' ?_
          exact subset_iUnion₂_of_subset a (hlevS a ha) (subset_iUnion_of_subset hlt subset_rfl)
        exact disjoint_left.2 fun x hxa hxb ↦ hnsel' b hb hxb (hsub hxa)
      rcases lt_trichotomy (ℓ (lev y) y) (ℓ (lev y) y') with hlt | heq | hgt
      · exact (hcross y hy y' hy' hl hlt).mono
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_right))
      · have hyB : y ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy, rfl, rfl⟩
        have hyB' : y' ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy', hl.symm, heq.symm⟩
        have hdisj := hsepdisj _ _ hyB hyB' hne
        simp only [Function.onFun] at hdisj
        have hrw : sep (lev y') (ℓ (lev y') y') y' = sep (lev y) (ℓ (lev y) y) y' := by
          rw [← hl, ← heq]
        rw [hrw]
        exact hdisj.mono (inter_subset_left.trans inter_subset_right)
          (inter_subset_left.trans inter_subset_right)
      · have hgt' : ℓ (lev y') y' < ℓ (lev y') y := by rw [← hl]; exact hgt
        exact (hcross y' hy' y hy hl.symm hgt').symm.mono
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_right))
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))
    · exact (hVdisj hl).mono inter_subset_right inter_subset_right

/-- **Fleissner's theorem for character `ℵ₁`**: under diamond for stationary systems and GCH,
every closed discrete set in a normal `T₁` space whose points have neighbourhood bases of size at
most `ℵ₁` is point-separated. -/
public theorem isPointSeparated (hdiam : DiamondForStationarySystemsUniv.{u})
    (hgch : Cardinals.GCH.{u}) [NormalSpace X] [T1Space X] [Nonempty W] (hW : #W ≤ ℵ₁)
    {N : X → W → Set X} (hNo : ∀ x w, IsOpen (N x w)) (hNx : ∀ x w, x ∈ N x w)
    (hN : ∀ x O, IsOpen O → x ∈ O → ∃ w, N x w ⊆ O)
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) : IsPointSeparated D := by
  suffices h : ∀ κ : Cardinal.{u}, ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ →
      IsPointSeparated D from h _ D hDc hDd le_rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro D hDc hDd hD
    have h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D' :=
      fun D' h1 h2 h3 ↦ ih _ h3 D' h1 h2 le_rfl
    rcases le_or_gt κ ℵ₀ with hκ | hκ
    · exact isPointSeparated_of_countable hDc hDd
        (Cardinal.le_aleph0_iff_set_countable.1 (hD.trans hκ))
    rcases Cardinal.isRegular_or_isSingular hκ.le with hreg | hsg
    · exact isPointSeparated_of_regular hW hNo hNx hN hκ hreg (hdiam κ hκ hreg) h_lt hDc hDd hD
    · have hcof : ℵ₀ ≤ κ.ord.cof :=
        Ordinal.aleph0_le_cof_iff.2 (Ordinal.one_lt_cof_iff.2 (Cardinal.isSuccLimit_ord hκ.le))
      rcases hcof.eq_or_lt with hc | hc
      · exact isPointSeparated_of_cof_eq_aleph0 hc.symm h_lt hDc hDd hD
      · have hWκ : #W < κ := hW.trans_lt (lt_of_le_of_lt
          (by rw [← succ_aleph0]; exact Order.succ_le_of_lt hc) hsg.cof_ord_lt)
        exact isPointSeparated_of_singular hNo hNx hN hgch hsg hc hWκ h_lt hDc hDd hD

end TopologyByExample.OpenProblems.Resolved.CharacterCwh
