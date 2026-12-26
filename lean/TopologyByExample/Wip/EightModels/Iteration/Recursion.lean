/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Letters

/-!
# Iterations defined by recursion

A definable operation which computes a stage from the earlier stages gives an iteration. Its entries
and their order are coded by one set of pairs of a stage and a coded entry or a coded comparison.
Two operations which agree at the stages below a cut give iterations with the same stages there.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ i j r v z C C' : ZFSet.{u}}

/-- The set of all pairs `(i, v)` with `v ∈ r(i)`. -/
noncomputable def flat (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i v ↦ ∃ x, ZFSet.pair i x ∈ r ∧ v ∈ x) (dom r) (ZFSet.sUnion (ran r))

theorem pair_mem_flat : ZFSet.pair i v ∈ flat r ↔ ∃ x, ZFSet.pair i x ∈ r ∧ v ∈ x :=
  pair_mem_pairSep_iff.trans ⟨fun h ↦ h.2.2, fun ⟨x, h, hv⟩ ↦
    ⟨GuideData.dom_of_mem h, ZFSet.mem_sUnion.mpr ⟨x, mem_ran.mpr ⟨i, h⟩, hv⟩, x, h, hv⟩⟩

theorem exists_of_mem_flat (hz : z ∈ flat r) : ∃ i v, z = ZFSet.pair i v := by
  obtain ⟨i, -, v, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨i, v, rfl⟩

theorem flat_mem (hr : r ∈ M) : flat r ∈ M := by
  have h : flat r = ZFSet.pairSep (fun i v ↦ ∃ x ∈ M, ZFSet.pair i x ∈ r ∧ v ∈ x) (dom r)
      (ZFSet.sUnion (ran r)) := by
    refine ext_pairs (fun _ ↦ exists_of_mem_flat) (fun z hz ↦ ?_) fun i v ↦ ?_
    · obtain ⟨i, -, v, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨i, v, rfl⟩
    · refine pair_mem_pairSep_iff.trans (Iff.trans ?_ pair_mem_pairSep_iff.symm)
      refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun ⟨x, h, hv⟩ ↦
        ⟨x, (of_pair_mem (TransitiveModel.trans hr h)).2, h, hv⟩, fun ⟨x, _, h⟩ ↦ ⟨x, h⟩⟩
  rw [h]
  exact pairSep_mem (by zfdef) (dom_mem hr) (sUnion_mem (ran_mem hr))

theorem definable_flat : Definable2 M fun y r ↦ y = flat r := by
  have h : Definable2 M fun y r ↦ (∀ z ∈ y, ∃ i ∈ M, ∃ v ∈ M, z = ZFSet.pair i v ∧ ∃ x ∈ M,
      ZFSet.pair i x ∈ r ∧ v ∈ x) ∧ ∀ i ∈ M, ∀ x ∈ M, ZFSet.pair i x ∈ r → ∀ v ∈ x,
        ZFSet.pair i v ∈ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ?_, fun h ↦ ⟨fun z hz ↦ ?_, fun i _ x _ hx v hv ↦ ?_⟩⟩
  · refine ext_pairs (fun z hz ↦ ?_) (fun _ ↦ exists_of_mem_flat) fun i v ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨i, -, v, -, h, -⟩ := h₁ z hz
      exact ⟨i, v, h⟩
    · obtain ⟨i', -, v', -, he, x, -, h⟩ := h₁ _ h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact pair_mem_flat.mpr ⟨x, h⟩
    · obtain ⟨x, hx, hv⟩ := pair_mem_flat.mp h
      have h' := of_pair_mem (TransitiveModel.trans (hρ 1) hx)
      exact h₂ i h'.1 x h'.2 hx v hv
  · rw [h] at hz
    obtain ⟨i, v, rfl⟩ := exists_of_mem_flat hz
    obtain ⟨x, hx, hv⟩ := pair_mem_flat.mp hz
    have h' := of_pair_mem (TransitiveModel.trans (hρ 1) hx)
    exact ⟨i, h'.1, v, TransitiveModel.trans h'.2 hv, rfl, x, h'.2, hx, hv⟩
  · rw [h]
    exact pair_mem_flat.mpr ⟨x, hx, hv⟩

theorem graph_mem {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hG : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M) (hGd : Definable3 M fun x r y ↦ y = G x r) (hκ : κ ∈ M) :
    wfRecGraph G κ ∈ M := by
  obtain ⟨f, hf, hff, hfd, hfa⟩ := mkFuncIn_mem hκ
    (fun x hx ↦ wfRec_mem hG hGd (TransitiveModel.trans hκ hx)) (wfRec_definable hG hGd)
  convert hf using 1
  refine ext_pairs (fun z hz ↦ ?_) hff.1 fun i v ↦ ?_
  · obtain ⟨y, -, rfl⟩ := mem_wfRecGraph.mp hz
    exact ⟨_, _, rfl⟩
  · rw [mem_wfRecGraph]
    constructor
    · rintro ⟨y, hy, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hfa i hy ▸ pair_apply_mem hff (hfd.symm ▸ hy)
    · intro h
      have hi : i ∈ κ := by
        rw [← hfd]
        exact GuideData.dom_of_mem h
      exact ⟨i, hi, by rw [← hfa i hi, apply_eq_of_mem hff h]⟩

/-- The set `C` consists of pairs with a stage in `κ`, and its section at a stage `j` is computed by
the operation `S` from the earlier sections. -/
structure IsRecursive (κ : ZFSet.{u}) (S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (C : ZFSet.{u}) :
    Prop where
  pairs : ∀ z ∈ C, ∃ j ∈ κ, ∃ v, z = ZFSet.pair j v
  step : ∀ j ∈ κ, ∀ v, ZFSet.pair j v ∈ C ↔ v ∈ S j (restrict C j)

/-- Every definable operation has a recursive set of pairs. -/
theorem exists_isRecursive (hκ : κ ∈ M) (hκo : ZFSet.IsOrdinal κ)
    {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} (hS : ∀ j ∈ M, ∀ C ∈ M, S j C ∈ M)
    (hSd : Definable3 M fun j C y ↦ y = S j C) : ∃ C ∈ M, IsRecursive κ S C := by
  let G (j r : ZFSet.{u}) := S j (flat r)
  have hG : ∀ j ∈ M, ∀ r ∈ M, G j r ∈ M := fun j hj r hr ↦ hS j hj _ (flat_mem hr)
  have hGd : Definable3 M fun j r y ↦ y = G j r := by
    have h : Definable3 M fun j r y ↦ ∃ c ∈ M, c = flat r ∧ y = S j c := by
      zfdef [definable_flat, hSd]
    exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨c, _, hc, h⟩ ↦ by subst hc; exact h,
      fun h ↦ ⟨_, flat_mem (hρ 1), rfl, h⟩⟩
  have hF : wfRecGraph G κ ∈ M := graph_mem hG hGd hκ
  have hFi {a : ZFSet.{u}} {i v : ZFSet.{u}} : ZFSet.pair i v ∈ flat (wfRecGraph G a) ↔
      i ∈ a ∧ v ∈ wfRec G i := by
    refine pair_mem_flat.trans ⟨fun ⟨x, hx, hv⟩ ↦ ?_, fun ⟨hi, hv⟩ ↦
      ⟨_, mem_wfRecGraph.mpr ⟨i, hi, rfl⟩, hv⟩⟩
    obtain ⟨y, hy, he⟩ := mem_wfRecGraph.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hy, hv⟩
  refine ⟨flat (wfRecGraph G κ), flat_mem hF, fun z hz ↦ ?_, fun j hj v ↦ ?_⟩
  · obtain ⟨i, v, rfl⟩ := exists_of_mem_flat hz
    exact ⟨i, (hFi.mp hz).1, v, rfl⟩
  · have he : restrict (flat (wfRecGraph G κ)) j = flat (wfRecGraph G j) := by
      refine ext_pairs (fun z hz ↦ exists_of_mem_flat (restrict_subset hz))
        (fun _ ↦ exists_of_mem_flat) fun i v ↦ ?_
      rw [pair_mem_restrict, hFi, hFi]
      exact ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h ↦ ⟨⟨hκo.isTransitive _ hj h.1, h.2⟩, h.1⟩⟩
    rw [hFi, he, wfRec_eq]
    exact and_iff_right hj

/-- Operations which agree at the stages below `i` have the same recursive sets below `i`. -/
theorem IsRecursive.restrict_eq {κ' : ZFSet.{u}} {S S' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hC : IsRecursive κ S C) (hC' : IsRecursive κ' S' C') (hi : ZFSet.IsOrdinal i) (hκ : i ⊆ κ)
    (hκ' : i ⊆ κ') (h : ∀ j ∈ i, ∀ c, S j c = S' j c) : restrict C i = restrict C' i := by
  have key : ∀ j, j ∈ i → ∀ v, ZFSet.pair j v ∈ C ↔ ZFSet.pair j v ∈ C' := by
    intro j
    induction j using ZFSet.inductionOn with
    | h j ih =>
      intro hj v
      have he : restrict C j = restrict C' j := by
        refine ext_pairs (fun z hz ↦ ?_) (fun z hz ↦ ?_) fun a b ↦ ?_
        · obtain ⟨a, -, b, h⟩ := hC.pairs z (restrict_subset hz)
          exact ⟨a, b, h⟩
        · obtain ⟨a, -, b, h⟩ := hC'.pairs z (restrict_subset hz)
          exact ⟨a, b, h⟩
        · rw [pair_mem_restrict, pair_mem_restrict]
          exact and_congr_left fun ha ↦ ih a ha (hi.isTransitive _ hj ha) b
      rw [hC.step j (hκ hj), hC'.step j (hκ' hj), he, h j hj]
  refine ext_pairs (fun z hz ↦ ?_) (fun z hz ↦ ?_) fun a b ↦ ?_
  · obtain ⟨a, -, b, h⟩ := hC.pairs z (restrict_subset hz)
    exact ⟨a, b, h⟩
  · obtain ⟨a, -, b, h⟩ := hC'.pairs z (restrict_subset hz)
    exact ⟨a, b, h⟩
  · rw [pair_mem_restrict, pair_mem_restrict]
    exact and_congr_left fun ha ↦ key a ha b

/-- The section of `C` at a stage contains the pairs `(0, e)` for the entries `e` of the stage, and
the pairs `(1, (p, (e', e)))` for the comparisons of the stage. -/
structure GuideData.IsCodedBy (D : GuideData M) (C : ZFSet.{u}) : Prop where
  ent : ∀ j ∈ D.κ, ∀ e, D.Ent j e ↔ ZFSet.pair j (ZFSet.pair (zfNat 0) e) ∈ C
  rel : ∀ j ∈ D.κ, ∀ p e' e, D.Rel j p e' e ↔
    ZFSet.pair j (ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair e' e))) ∈ C

/-- Every set of pairs codes the entries and their order for an iteration. -/
theorem exists_isCodedBy {b T : ZFSet.{u}} (hκ : κ ∈ M) (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ M)
    (hbo : ZFSet.IsOrdinal b) (hT : IsPatternsIn M (κ \ b) T) (hC : C ∈ M) :
    ∃ D : GuideData M, D.κ = κ ∧ D.b = b ∧ D.T = T ∧ D.IsCodedBy C := by
  have hR := ran_mem (ran_mem hC)
  have hn (n : ℕ) : zfNat.{u} n ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  let X (n : ℕ) := ZFSet.pairSep (fun j e ↦ ZFSet.pair j (ZFSet.pair (zfNat n) e) ∈ C) κ
    (ran (ran C))
  have hX (n : ℕ) : X n ∈ M := by
    have hnM := hn n
    exact pairSep_mem (by zfdef) hκ hR
  have hXi {n : ℕ} {j e : ZFSet.{u}} (hj : j ∈ κ) :
      ZFSet.pair j e ∈ X n ↔ ZFSet.pair j (ZFSet.pair (zfNat n) e) ∈ C :=
    pair_mem_pairSep_iff.trans ⟨fun h ↦ h.2.2, fun h ↦
      ⟨hj, mem_ran.mpr ⟨_, mem_ran.mpr ⟨j, h⟩⟩, h⟩⟩
  exact ⟨⟨κ, b, T, X 0, X 1, hκ, hκo, hb, hbo, hX 0, hX 1, hT⟩, rfl, rfl, rfl,
    fun j hj e ↦ hXi hj, fun j hj p e' e ↦ hXi hj⟩

/-- Iterations with the same patterns below `i` whose codes have the same part below `i` agree below
`i`. -/
theorem GuideData.IsCodedBy.agree {D D' : GuideData M} (h : D.IsCodedBy C) (h' : D'.IsCodedBy C')
    (hb : D.b = D'.b) (hi : i ⊆ D.κ) (hi' : i ⊆ D'.κ)
    (hT : ∀ t, dom t ⊆ i → (t ∈ D.T ↔ t ∈ D'.T)) (hC : restrict C i = restrict C' i) :
    GuideData.Agree D D' i := by
  have key {j v : ZFSet.{u}} (hj : j ∈ i) : ZFSet.pair j v ∈ C ↔ ZFSet.pair j v ∈ C' := by
    have h := ZFSet.ext_iff.mp hC (ZFSet.pair j v)
    rwa [pair_mem_restrict, pair_mem_restrict, and_iff_left hj, and_iff_left hj] at h
  exact ⟨hb, hi, hi', hT, fun j hj e ↦ (h.ent j (hi hj) e).trans ((key hj).trans
    (h'.ent j (hi' hj) e).symm), fun j hj p e' e ↦ (h.rel j (hi hj) p e' e).trans ((key hj).trans
      (h'.rel j (hi' hj) p e' e).symm)⟩

end TopologyByExample.Forcing.EightModels

end
