/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Connectedness

/-!
# Locally relatively compact, not countably paracompact, with a dispersion point (TBE-OP-9939)

There is a locally relatively compact space with a dispersion point that is not countably
paracompact.

Let `Z = P × C`, with `P` the deleted Tychonoff plank and `C = 2^ℕ` the Cantor space, and let
`X = Z ∪ {p}`. A set `U ⊆ X` is open when its trace on `Z` is open in the product topology, every
point `(x, 2k, c)` of the trace on an even finite row has a neighbourhood `V` of `(x, c)` such that
`(y, m, d) ∈ U` for `(y, d) ∈ V`, `d ≠ c` and `m = 2k ± 1`, and `p ∈ U` whenever the trace meets
row `0`.

* Points on consecutive finite rows over the same `(x, c)` cannot be separated by a clopen set,
  since `C` has no isolated points, and every point of `Z` lies in the closure of finite rows. A
  clopen set missing `p` misses row `0` and hence everything: `X` is connected.
* Off `p`, the column and Cantor coordinates separate points of a connected set, and two points
  on one fibre are separated by `{row = j} ∪ {d ≠ c}` and `{row ≠ j} ∪ {d ≠ c}`.
* `{p}` has closure `{p} ∪ row 0`; a point on row `n` lies in the open set of rows `≤ 2n + 1`
  (with `p`), inside the closed compact set of rows `≤ 2n + 2`; a point `(a, ω, c)` lies in the open
  set of points with column `≤ a` off row `0`, inside the closed compact set of columns `≤ a`.
* The slice `P × {c₀}` is a closed copy of the deleted plank, which is not countably paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9939

namespace CantorPlank

/-- The underlying set of the space minus its dispersion point. -/
abbrev Z : Type := DeletedTychonoffPlank × (ℕ → Bool)

/-- The point `(y, m)` of the deleted plank. -/
abbrev mk (y : OnePoint OmegaOne) (m : ℕ) : DeletedTychonoffPlank := DeletedTychonoffPlank.mkNat y m

/-- The condition tying even finite rows to the adjacent odd rows. -/
def Cond (S : Set Z) : Prop :=
  ∀ z ∈ S, ∀ k : ℕ, z.1.val.2 = ((2 * k : ℕ) : OnePoint ℕ) →
    ∃ V ∈ 𝓝 (z.1.val.1, z.2), ∀ q ∈ V, q.2 ≠ z.2 → ∀ m : ℕ, (m = 2 * k + 1 ∨ m + 1 = 2 * k) →
      (mk q.1 m, q.2) ∈ S

theorem cond_univ : Cond univ := fun _ _ _ _ ↦ ⟨univ, univ_mem, fun _ _ _ _ _ ↦ trivial⟩

theorem Cond.inter {S T : Set Z} (hS : Cond S) (hT : Cond T) : Cond (S ∩ T) := by
  intro z hz k hk
  obtain ⟨V, hV, hVS⟩ := hS z hz.1 k hk
  obtain ⟨W, hW, hWT⟩ := hT z hz.2 k hk
  exact ⟨V ∩ W, inter_mem hV hW, fun q hq hne m hm ↦ ⟨hVS q hq.1 hne m hm, hWT q hq.2 hne m hm⟩⟩

/-- Sets of the form `{P} ∪ {d ≠ c}` satisfy the condition. -/
theorem cond_or_ne (P : Z → Prop) (c : ℕ → Bool) : Cond {z | P z ∨ z.2 ≠ c} := by
  intro z _ k _
  by_cases hz : z.2 = c
  · exact ⟨univ, univ_mem, fun q _ hne _ _ ↦ Or.inr (hz ▸ hne)⟩
  · refine ⟨univ ×ˢ {c}ᶜ, prod_mem_nhds univ_mem (isOpen_compl_singleton.mem_nhds hz),
      fun q hq _ _ _ ↦ Or.inr hq.2⟩

/-- Sets depending only on the column and Cantor coordinates satisfy the condition. -/
theorem cond_of_open (O : Set (OnePoint OmegaOne × (ℕ → Bool))) (hO : IsOpen O) :
    Cond {z | (z.1.val.1, z.2) ∈ O} :=
  fun _ hz _ _ ↦ ⟨O, hO.mem_nhds hz, fun _ hq _ _ _ ↦ hq⟩

/-- Sets depending only on the column satisfy the condition. -/
theorem cond_col {N : Set (OnePoint OmegaOne)} (hN : IsOpen N) : Cond {z : Z | z.1.val.1 ∈ N} :=
  fun _ hz _ _ ↦ ⟨N ×ˢ univ, prod_mem_nhds (hN.mem_nhds hz) univ_mem, fun _ hq _ _ _ ↦ hq.1⟩

/-- Sets depending only on the row satisfy the condition when closed under adjacent rows. -/
theorem cond_row {A : Set (OnePoint ℕ)}
    (hA : ∀ k : ℕ, ((2 * k : ℕ) : OnePoint ℕ) ∈ A → ∀ m : ℕ, (m = 2 * k + 1 ∨ m + 1 = 2 * k) →
      ((m : ℕ) : OnePoint ℕ) ∈ A) : Cond {z : Z | z.1.val.2 ∈ A} :=
  fun _ hz k hk ↦ ⟨univ, univ_mem, fun _ _ _ m hm ↦ hA k (hk ▸ hz) m hm⟩

/-- The topology of the space. -/
@[instance_reducible]
def tau : TopologicalSpace (Option Z) where
  IsOpen U := IsOpen (some ⁻¹' U : Set Z) ∧ Cond (some ⁻¹' U) ∧
    ∀ z : Z, some z ∈ U → z.1.val.2 = ((0 : ℕ) : OnePoint ℕ) → none ∈ U
  isOpen_univ := ⟨isOpen_univ, cond_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1, fun z hz h0 ↦ ⟨hU.2.2 z hz.1 h0, hV.2.2 z hz.2 h0⟩⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h𝒰 U hU).1
    · rintro z ⟨U, hU, hz⟩ k hk
      obtain ⟨V, hV, hVU⟩ := (h𝒰 U hU).2.1 z hz k hk
      exact ⟨V, hV, fun q hq hne m hm ↦ ⟨U, hU, hVU q hq hne m hm⟩⟩
    · rintro z ⟨U, hU, hz⟩ h0
      exact ⟨U, hU, (h𝒰 U hU).2.2 z hz h0⟩

attribute [local instance] tau

theorem isOpen_iff {U : Set (Option Z)} : IsOpen U ↔ IsOpen (some ⁻¹' U : Set Z) ∧
    Cond (some ⁻¹' U) ∧ ∀ z : Z, some z ∈ U → z.1.val.2 = ((0 : ℕ) : OnePoint ℕ) → none ∈ U :=
  Iff.rfl

/-- Sets containing `p` are open when their trace is open and satisfies the condition. -/
theorem isOpen_of_none {S : Set Z} (hS : IsOpen S) (hC : Cond S) :
    IsOpen {w : Option Z | ∀ z, w = some z → z ∈ S} :=
  have h : (some ⁻¹' {w : Option Z | ∀ z, w = some z → z ∈ S} : Set Z) = S := by
    ext z
    exact ⟨fun h ↦ h z rfl, fun h z' hz' ↦ Option.some_injective _ hz' ▸ h⟩
  ⟨by rw [h]; exact hS, by rw [h]; exact hC, fun _ _ _ z h ↦ by cases h⟩

/-- Images of open sets off row `0` satisfying the condition are open. -/
theorem isOpen_image_some {S : Set Z} (hS : IsOpen S) (hC : Cond S)
    (h0 : ∀ z ∈ S, z.1.val.2 ≠ ((0 : ℕ) : OnePoint ℕ)) : IsOpen (some '' S : Set (Option Z)) := by
  have h : (some ⁻¹' (some '' S : Set (Option Z)) : Set Z) = S :=
    preimage_image_eq S (Option.some_injective _)
  refine ⟨by rw [h]; exact hS, by rw [h]; exact hC, fun z hz hz0 ↦ ?_⟩
  rw [← mem_preimage, h] at hz
  exact absurd hz0 (h0 z hz)

theorem continuous_some_comp {K : Type*} [TopologicalSpace K] {g : K → Z} (hg : Continuous g) :
    Continuous fun x ↦ (some (g x) : Option Z) :=
  continuous_def.2 fun _ hU ↦ hU.1.preimage hg

theorem continuous_mk (m : ℕ) : Continuous fun q : OnePoint OmegaOne × (ℕ → Bool) ↦
    ((mk q.1 m, q.2) : Z) :=
  ((DeletedTychonoffPlank.continuous_mkNat m).comp continuous_fst).prodMk continuous_snd

/-- The Cantor space has no isolated points. -/
theorem exists_ne_of_mem_nhds {c : ℕ → Bool} {W : Set (ℕ → Bool)} (hW : W ∈ 𝓝 c) :
    ∃ d ∈ W, d ≠ c := by
  let f : ℕ → ℕ → Bool := fun n ↦ Function.update c n (!c n)
  have hf : Tendsto f atTop (𝓝 c) := by
    refine tendsto_pi_nhds.2 fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne (ne_of_lt hn) _ _).symm
  obtain ⟨n, hn⟩ := (hf.eventually hW).exists
  refine ⟨f n, hn, fun h ↦ ?_⟩
  have := congrFun h n
  simp [f] at this

theorem exists_ne_of_mem_nhds_prod {x : OnePoint OmegaOne} {c : ℕ → Bool}
    {V : Set (OnePoint OmegaOne × (ℕ → Bool))} (hV : V ∈ 𝓝 (x, c)) : ∃ d, (x, d) ∈ V ∧ d ≠ c :=
  exists_ne_of_mem_nhds ((Continuous.prodMk_right x).continuousAt.preimage_mem_nhds hV)

/-! ### Connectedness -/

theorem not_mem_rows {s : Set (Option Z)} (hs : IsClopen s) (hn : none ∉ s) :
    ∀ n : ℕ, ∀ x c, some ((mk x n, c) : Z) ∉ s := by
  intro n
  induction n with
  | zero => exact fun x c h ↦ hn (hs.isOpen.2.2 _ h rfl)
  | succ n ih =>
    intro x c h
    rcases Nat.even_or_odd n with ⟨k, hk⟩ | ⟨k, hk⟩
    · refine ih x c (hs.isClosed.closure_subset (mem_closure_iff.2 fun U hU hxU ↦ ?_))
      obtain ⟨V, hV, hVU⟩ := hU.2.1 _ hxU k (by rw [show n = 2 * k by omega]; rfl)
      have hV2 : {q | (mk q.1 (n + 1), q.2) ∈ (some ⁻¹' s : Set Z)} ∈ 𝓝 (x, c) :=
        (hs.isOpen.1.preimage (continuous_mk (n + 1))).mem_nhds h
      obtain ⟨d, hd, hdc⟩ := exists_ne_of_mem_nhds_prod (inter_mem hV hV2)
      exact ⟨some (mk x (n + 1), d), hVU (x, d) hd.1 hdc (n + 1) (Or.inl (by omega)), hd.2⟩
    · obtain ⟨V, hV, hVs⟩ :=
        hs.isOpen.2.1 _ h (k + 1) (by rw [show n + 1 = 2 * (k + 1) by omega]; rfl)
      obtain ⟨d, hd, hdc⟩ := exists_ne_of_mem_nhds_prod hV
      exact ih x d (hVs (x, d) hd hdc n (Or.inr (by omega)))

theorem eq_empty_of_isClopen {s : Set (Option Z)} (hs : IsClopen s) (hn : none ∉ s) : s = ∅ := by
  refine eq_empty_of_forall_notMem fun w hw ↦ ?_
  induction w with
  | none => exact hn hw
  | some z =>
    obtain ⟨⟨⟨x, r⟩, hz⟩, c⟩ := z
    induction r using OnePoint.rec with
    | coe n => exact not_mem_rows hs hn n x c hw
    | infty =>
      induction x using OnePoint.rec with
      | infty => exact hz rfl
      | coe a =>
        have hO : {k : OnePoint ℕ | ((DeletedTychonoffPlank.mkCoe a k, c) : Z) ∈
            (some ⁻¹' s : Set Z)} ∈ 𝓝 ∞ :=
          (hs.isOpen.1.preimage ((DeletedTychonoffPlank.continuous_mkCoe_right a).prodMk
            continuous_const)).mem_nhds hw
        obtain ⟨m, hm⟩ := (TychonoffPlank.tendsto_coe_nat_infty.eventually hO).exists
        exact not_mem_rows hs hn m a c hm

theorem preconnectedSpace : PreconnectedSpace (Option Z) := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  by_cases hn : none ∈ s
  · right
    have := eq_empty_of_isClopen hs.compl (fun h ↦ h hn)
    rwa [compl_empty_iff] at this
  · exact Or.inl (eq_empty_of_isClopen hs hn)

/-! ### The complement of the dispersion point -/

theorem isTotallyDisconnected : IsTotallyDisconnected ({none}ᶜ : Set (Option Z)) := by
  intro t ht htc
  have sep : ∀ u v : Set (Option Z), IsOpen u → IsOpen v → t ⊆ u ∪ v →
      (∀ w ∈ t, w ∈ u → w ∈ v → False) → ∀ a ∈ t, ∀ b ∈ t, a ∈ u → b ∈ v → False := by
    intro u v hu hv htuv hdis a ha b hb hau hbv
    obtain ⟨w, hwt, hwu, hwv⟩ := htc u v hu hv htuv ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
    exact hdis w hwt hwu hwv
  have hsome : ∀ w ∈ t, ∃ z, w = some z := fun w hw ↦ by
    induction w with
    | none => exact absurd rfl (ht hw)
    | some z => exact ⟨z, rfl⟩
  -- all points of `t` share their Cantor coordinate
  have hcant : ∀ za zb : Z, some za ∈ t → some zb ∈ t → za.2 = zb.2 := by
    intro za zb ha hb
    by_contra hne
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
    let u := {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.2 i = za.2 i}}
    let v := {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.2 i ≠ za.2 i}}
    have hc : Continuous fun z : Z ↦ z.2 i := (continuous_apply i).comp continuous_snd
    have hcq : Continuous fun q : OnePoint OmegaOne × (ℕ → Bool) ↦ q.2 i :=
      (continuous_apply i).comp continuous_snd
    refine sep u v (isOpen_of_none (hc.isOpen_preimage {za.2 i} (isOpen_discrete _))
        (cond_of_open _ (hcq.isOpen_preimage {za.2 i} (isOpen_discrete _))))
      (isOpen_of_none (hc.isOpen_preimage {za.2 i}ᶜ (isOpen_discrete _))
        (cond_of_open _ (hcq.isOpen_preimage {za.2 i}ᶜ (isOpen_discrete _))))
      (fun w hw ↦ ?_) (fun w hw hu hv ↦ ?_) _ ha _ hb (fun z hz ↦ ?_) (fun z hz ↦ ?_)
    · obtain ⟨z, rfl⟩ := hsome w hw
      by_cases h : z.2 i = za.2 i
      · exact Or.inl fun z' hz' ↦ Option.some_injective _ hz' ▸ h
      · exact Or.inr fun z' hz' ↦ Option.some_injective _ hz' ▸ h
    · obtain ⟨z, rfl⟩ := hsome w hw
      exact hv z rfl (hu z rfl)
    · rw [Option.some_injective _ hz]
      rfl
    · rw [← Option.some_injective _ hz]
      exact fun h ↦ hi h.symm
  intro a ha b hb
  obtain ⟨za, rfl⟩ := hsome a ha
  obtain ⟨zb, rfl⟩ := hsome b hb
  by_contra hab
  have hzab : za ≠ zb := fun h ↦ hab (h ▸ rfl)
  by_cases hcol : za.1.val.1 = zb.1.val.1
  · -- same column and Cantor coordinate: the rows differ
    have hrow : za.1.val.2 ≠ zb.1.val.2 := fun h ↦
      hzab (Prod.ext (Subtype.ext (Prod.ext hcol h)) (hcant za zb ha hb))
    have key : ∀ j : ℕ, ∀ z₁ z₂ : Z, some z₁ ∈ t → some z₂ ∈ t →
        z₁.1.val.2 = (j : OnePoint ℕ) → z₂.1.val.2 ≠ (j : OnePoint ℕ) → False := by
      intro j z₁ z₂ h₁ h₂ hj₁ hj₂
      let S₁ := {z : Z | z.1.val.2 = (j : OnePoint ℕ) ∨ z.2 ≠ za.2}
      let S₂ := {z : Z | z.1.val.2 ≠ (j : OnePoint ℕ) ∨ z.2 ≠ za.2}
      have hrc : Continuous fun z : Z ↦ z.1.val.2 :=
        continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)
      have hj : IsOpen ({(j : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        rw [← image_singleton]
        exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)
      have hne : IsOpen {z : Z | z.2 ≠ za.2} :=
        isOpen_compl_singleton.preimage continuous_snd
      refine sep {w | ∀ z, w = some z → z ∈ S₁} {w | ∀ z, w = some z → z ∈ S₂}
        (isOpen_of_none ((hj.preimage hrc).union hne) (cond_or_ne _ _))
        (isOpen_of_none ((isOpen_compl_singleton.preimage hrc).union hne) (cond_or_ne _ _))
        (fun w hw ↦ ?_) (fun w hw hu hv ↦ ?_) _ h₁ _ h₂ (fun z hz ↦ ?_) (fun z hz ↦ ?_)
      · obtain ⟨z, rfl⟩ := hsome w hw
        by_cases h : z.1.val.2 = (j : OnePoint ℕ)
        · exact Or.inl fun z' hz' ↦ Or.inl (Option.some_injective _ hz' ▸ h)
        · exact Or.inr fun z' hz' ↦ Or.inl (Option.some_injective _ hz' ▸ h)
      · obtain ⟨z, rfl⟩ := hsome w hw
        have hz2 : z.2 = za.2 := hcant z za hw ha
        rcases hu z rfl with h1 | h1
        · rcases hv z rfl with h2 | h2
          · exact h2 h1
          · exact h2 hz2
        · exact h1 hz2
      · exact Or.inl (Option.some_injective _ hz ▸ hj₁)
      · exact Or.inl (Option.some_injective _ hz ▸ hj₂)
    by_cases hfin : za.1.val.2 = ∞
    · obtain ⟨j, hj⟩ := OnePoint.ne_infty_iff_exists.1 fun h ↦ hrow (hfin.trans h.symm)
      exact key j zb za hb ha hj.symm fun h ↦ OnePoint.infty_ne_coe j (hfin.symm.trans h)
    · obtain ⟨j, hj⟩ := OnePoint.ne_infty_iff_exists.1 hfin
      exact key j za zb ha hb hj.symm fun h ↦ hrow (hj.symm.trans h.symm)
  · -- different columns
    have : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
    have : TotallySeparatedSpace (OnePoint OmegaOne) :=
      totallySeparatedSpace_of_injective (onePointHomeomorphWithTop OmegaOne).continuous
        (onePointHomeomorphWithTop OmegaOne).injective
    obtain ⟨N, hN, haN, hbN⟩ := exists_isClopen_of_totally_separated hcol
    have hcc : Continuous fun z : Z ↦ z.1.val.1 :=
      continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)
    refine sep {w | ∀ z, w = some z → z ∈ {z : Z | z.1.val.1 ∈ N}}
      {w | ∀ z, w = some z → z ∈ {z : Z | z.1.val.1 ∈ Nᶜ}}
      (isOpen_of_none (hN.isOpen.preimage hcc) (cond_col hN.isOpen))
      (isOpen_of_none (hN.isClosed.isOpen_compl.preimage hcc) (cond_col hN.isClosed.isOpen_compl))
      (fun w hw ↦ ?_) (fun w hw hu hv ↦ ?_) _ ha _ hb (fun z hz ↦ ?_) (fun z hz ↦ ?_)
    · obtain ⟨z, rfl⟩ := hsome w hw
      by_cases h : z.1.val.1 ∈ N
      · exact Or.inl fun z' hz' ↦ Option.some_injective _ hz' ▸ h
      · exact Or.inr fun z' hz' ↦ Option.some_injective _ hz' ▸ h
    · obtain ⟨z, rfl⟩ := hsome w hw
      exact hv z rfl (hu z rfl)
    · exact Option.some_injective _ hz ▸ haN
    · exact Option.some_injective _ hz ▸ hbN

/-! ### Local relative compactness -/

theorem isCompact_closure {U F K : Set (Option Z)} (hF : IsClosed F) (hK : IsCompact K)
    (hUF : U ⊆ F) (hFK : F ⊆ K) : IsCompact (closure U) :=
  (hK.of_isClosed_subset hF hFK).of_isClosed_subset isClosed_closure (closure_minimal hUF hF)

theorem continuous_row : Continuous fun z : Z ↦ z.1.val.2 :=
  continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)

theorem continuous_col : Continuous fun z : Z ↦ z.1.val.1 :=
  continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)

theorem eq_mk {z : Z} {j : ℕ} (h : z.1.val.2 = (j : OnePoint ℕ)) :
    z = (mk z.1.val.1 j, z.2) :=
  Prod.ext (Subtype.ext (Prod.ext rfl h)) rfl

theorem coe_ne_coe {m n : ℕ} (h : m ≠ n) : (m : OnePoint ℕ) ≠ (n : OnePoint ℕ) :=
  fun h' ↦ h (OnePoint.coe_injective h')

theorem exists_none : ∃ U : Set (Option Z), IsOpen U ∧ none ∈ U ∧ IsCompact (closure U) := by
  let A : Set (OnePoint ℕ) := {((0 : ℕ) : OnePoint ℕ)}ᶜ
  have hA : Cond {z : Z | z.1.val.2 ∈ A} := cond_row fun k hk m hm ↦
    coe_ne_coe (by have : k ≠ 0 := fun h ↦ hk (by rw [h]; rfl); omega)
  have hG : IsOpen (some '' {z : Z | z.1.val.2 ∈ A} : Set (Option Z)) :=
    isOpen_image_some (isOpen_compl_singleton.preimage continuous_row) hA fun _ hz ↦ hz
  have hU : IsOpen ({none} : Set (Option Z)) := by
    have h : (some ⁻¹' ({none} : Set (Option Z)) : Set Z) = ∅ := by ext; simp
    exact ⟨by rw [h]; exact isOpen_empty, by rw [h]; exact fun _ h ↦ h.elim, fun _ _ _ ↦ rfl⟩
  refine ⟨{none}, hU, rfl, isCompact_closure hG.isClosed_compl
    ((isCompact_range (continuous_some_comp (continuous_mk 0))).insert none) ?_ ?_⟩
  · rintro _ rfl ⟨z, _, hz⟩
    cases hz
  · intro w hw
    induction w with
    | none => exact mem_insert _ _
    | some z =>
      have h0 : z.1.val.2 = ((0 : ℕ) : OnePoint ℕ) := by
        by_contra h
        exact hw ⟨z, h, rfl⟩
      exact mem_insert_of_mem _ ⟨(z.1.val.1, z.2), congrArg some (eq_mk h0).symm⟩

theorem exists_row (n : ℕ) (z : Z) (hz : z.1.val.2 = (n : OnePoint ℕ)) :
    ∃ U : Set (Option Z), IsOpen U ∧ some z ∈ U ∧ IsCompact (closure U) := by
  let A : Set (OnePoint ℕ) := (↑) '' Iic (2 * n + 1)
  let B : Set (OnePoint ℕ) := ((↑) '' Iic (2 * n + 2))ᶜ
  have hAo : IsOpen A := OnePoint.isOpen_image_coe.2 (isOpen_discrete _)
  have hBo : IsOpen B := ((finite_Iic _).image _).isClosed.isOpen_compl
  have hAc : Cond {z : Z | z.1.val.2 ∈ A} := cond_row fun k hk m hm ↦ by
    obtain ⟨j, hj, hjk⟩ := hk
    have := OnePoint.coe_injective hjk
    exact ⟨m, by simp only [mem_Iic] at hj ⊢; omega, rfl⟩
  have hBc : Cond {z : Z | z.1.val.2 ∈ B} := cond_row fun k hk m hm ⟨j, hj, hjm⟩ ↦ by
    have := OnePoint.coe_injective hjm
    refine hk ⟨2 * k, ?_, rfl⟩
    simp only [mem_Iic] at hj ⊢
    by_contra h
    omega
  have hG : IsOpen (some '' {z : Z | z.1.val.2 ∈ B} : Set (Option Z)) :=
    isOpen_image_some (hBo.preimage continuous_row) hBc fun _ hz h ↦ hz ⟨0, by simp, h.symm⟩
  let K : Set (Option Z) := insert none (⋃ j ∈ Finset.range (2 * n + 3),
    range fun q : OnePoint OmegaOne × (ℕ → Bool) ↦ some (mk q.1 j, q.2))
  have hK : IsCompact K := ((Finset.range (2 * n + 3)).isCompact_biUnion fun j _ ↦
    isCompact_range (continuous_some_comp (continuous_mk j))).insert none
  refine ⟨{w | ∀ z, w = some z → z ∈ {z : Z | z.1.val.2 ∈ A}},
    isOpen_of_none (hAo.preimage continuous_row) hAc,
    fun z' hz' ↦ ?_, isCompact_closure hG.isClosed_compl hK ?_ ?_⟩
  · rw [← Option.some_injective _ hz']
    change z.1.val.2 ∈ A
    rw [hz]
    exact ⟨n, by simp only [mem_Iic]; omega, rfl⟩
  · rintro w hw ⟨z', hz'B, rfl⟩
    obtain ⟨j, hj, hjz⟩ := hw z' rfl
    refine hz'B ⟨j, ?_, hjz⟩
    simp only [mem_Iic] at hj ⊢
    omega
  · intro w hw
    induction w with
    | none => exact mem_insert _ _
    | some z' =>
      have hB : z'.1.val.2 ∉ B := fun h ↦ hw ⟨z', h, rfl⟩
      obtain ⟨j, hj, hjz⟩ := not_not.1 hB
      refine mem_insert_of_mem _ (mem_biUnion (x := j) ?_ ⟨(z'.1.val.1, z'.2), ?_⟩)
      · simp only [mem_Iic] at hj
        simp only [Finset.coe_range, mem_Iio]
        omega
      · exact congrArg some (eq_mk hjz.symm).symm

theorem exists_last (a : OmegaOne) (z : Z) (hz : z.1.val.1 = (a : OnePoint OmegaOne))
    (hzr : z.1.val.2 = ∞) :
    ∃ U : Set (Option Z), IsOpen U ∧ some z ∈ U ∧ IsCompact (closure U) := by
  let N : Set (OnePoint OmegaOne) := (↑) '' Iic a
  have hNo : IsOpen N := OnePoint.isOpen_image_coe.2 (OmegaOne.isOpen_Iic a)
  have hNc : IsCompact N := (OmegaOne.isCompact_Iic a).image OnePoint.continuous_coe
  let A : Set (OnePoint ℕ) := {((0 : ℕ) : OnePoint ℕ)}ᶜ
  have hA : Cond {z : Z | z.1.val.2 ∈ A} := cond_row fun k hk m hm ↦
    coe_ne_coe (by have : k ≠ 0 := fun h ↦ hk (by rw [h]; rfl); omega)
  let S : Set Z := {z : Z | z.1.val.1 ∈ N} ∩ {z : Z | z.1.val.2 ∈ A}
  have hS : IsOpen S :=
    (hNo.preimage continuous_col).inter (isOpen_compl_singleton.preimage continuous_row)
  have hU : IsOpen (some '' S : Set (Option Z)) :=
    isOpen_image_some hS ((cond_col hNo).inter hA) fun _ hz ↦ hz.2
  have hG : IsOpen {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.1.val.1 ∈ Nᶜ}} :=
    isOpen_of_none (hNc.isClosed.isOpen_compl.preimage continuous_col)
      (cond_col hNc.isClosed.isOpen_compl)
  let g : OmegaOne × (OnePoint ℕ × (ℕ → Bool)) → Option Z :=
    fun q ↦ some (DeletedTychonoffPlank.mkCoe q.1 q.2.1, q.2.2)
  have hg : Continuous g := continuous_some_comp
    ((DeletedTychonoffPlank.continuous_mkCoe.comp
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
      (continuous_snd.comp continuous_snd))
  refine ⟨some '' S, hU, ⟨z, ⟨⟨a, mem_Iic.2 le_rfl, hz.symm⟩, ?_⟩, rfl⟩,
    isCompact_closure hG.isClosed_compl
      (((OmegaOne.isCompact_Iic a).prod isCompact_univ).image hg) ?_ ?_⟩
  · change z.1.val.2 ∈ A
    rw [hzr]
    exact (OnePoint.coe_ne_infty 0).symm
  · rintro _ ⟨z', hz', rfl⟩ h
    exact h z' rfl hz'.1
  · intro w hw
    induction w with
    | none => exact absurd (fun z h ↦ by cases h) hw
    | some z' =>
      have hN : z'.1.val.1 ∈ N := by
        by_contra h
        exact hw fun z'' hz'' ↦ Option.some_injective _ hz'' ▸ h
      obtain ⟨y, hy, hyz⟩ := hN
      refine ⟨(y, z'.1.val.2, z'.2), ⟨hy, trivial⟩, ?_⟩
      exact congrArg some (Prod.ext (Subtype.ext (Prod.ext hyz rfl)) rfl)

theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace (Option Z) := by
  refine ⟨fun w ↦ ?_⟩
  induction w with
  | none => exact exists_none
  | some z =>
    by_cases hr : z.1.val.2 = ∞
    · have hc : z.1.val.1 ≠ ∞ := fun h ↦ z.1.property (Prod.ext h hr)
      obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.1 hc
      exact exists_last a z ha.symm hr
    · obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.1 hr
      exact exists_row n z hn.symm

/-! ### A closed copy of the deleted plank -/

/-- The slice of the deleted plank at the constant Cantor point. -/
def slice (z : DeletedTychonoffPlank) : Option Z := some (z, fun _ ↦ false)

theorem isClosedEmbedding_slice : IsClosedEmbedding slice := by
  let c₀ : ℕ → Bool := fun _ ↦ false
  have hcont : Continuous slice := continuous_some_comp (continuous_id.prodMk continuous_const)
  have hne : IsOpen {z : Z | z.2 ≠ c₀} := isOpen_compl_singleton.preimage continuous_snd
  have hnec : Cond {z : Z | z.2 ≠ c₀} := fun z hz _ _ ↦
    ⟨univ ×ˢ {c₀}ᶜ, prod_mem_nhds univ_mem (isOpen_compl_singleton.mem_nhds hz),
      fun _ hq _ _ _ ↦ hq.2⟩
  refine IsClosedEmbedding.mk ⟨⟨le_antisymm (continuous_iff_le_induced.1 hcont)
    (TopologicalSpace.le_def.2 fun O hO ↦ isOpen_induced_iff.2 ⟨_, isOpen_of_none
      ((hO.preimage continuous_fst).union hne) (cond_or_ne (fun z ↦ z.1 ∈ O) c₀), ?_⟩)⟩,
    fun x y h ↦ (Prod.ext_iff.1 (Option.some_injective _ h)).1⟩ ?_
  · ext z
    refine ⟨fun h ↦ (h (z, c₀) rfl).resolve_right (fun h ↦ h rfl), fun h z' hz' ↦ ?_⟩
    rw [← Option.some_injective _ hz']
    exact Or.inl h
  · have h : (range slice)ᶜ = {w : Option Z | ∀ z, w = some z → z ∈ {z : Z | z.2 ≠ c₀}} := by
      ext w
      induction w with
      | none =>
        refine ⟨fun _ z h ↦ (by cases h), fun _ hr ↦ ?_⟩
        obtain ⟨_, h⟩ := hr
        cases h
      | some z =>
        refine ⟨fun h z' hz' hz'c ↦ h ⟨z.1, ?_⟩, fun h ⟨y, hy⟩ ↦ h (y, c₀) hy.symm rfl⟩
        obtain rfl := Option.some_injective _ hz'
        exact congrArg some (Prod.ext rfl hz'c.symm)
    exact isOpen_compl_iff.1 (h ▸ isOpen_of_none hne hnec)

theorem hasDispersionPoint : HasDispersionPoint (Option Z) where
  toPreconnectedSpace := preconnectedSpace
  exists_point := ⟨none, isTotallyDisconnected⟩

end CantorPlank

open CantorPlank in
attribute [local instance] tau in
/-- TBE-OP-9939: a locally relatively compact space with a dispersion point that is not
countably paracompact. -/
theorem curated100Frontier9939 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9939 :=
  ⟨Option Z, tau, hasDispersionPoint, locallyRelativelyCompactSpace, fun _ ↦
      DeletedTychonoffPlank.not_countablyParacompactSpace
        (isClosedEmbedding_slice.countablyParacompactSpace (Y := Option Z))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9939
