/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsPoset
public import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.FilterMiller.Submodel

/-!
# Promises and countable elementary submodels

A countable elementary submodel which contains the constant occurring in the conditions is closed
under the operations on pairs used in the skeleton construction. It contains a test sequence for
each of its good pairs with promises. An isomorphism of such submodels fixes the pairs and the
test sequences, so a pair wide for a promise of the submodel is also wide for the union of the
promise and its image.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.PPointLimit
  Forcing.ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K K₁ K₂ h 𝒜 ℬ x y : ZFSet.{u}}
  {p q d : Pre} {o s t : Finset ℕ}

/-! ### Hereditarily countable parameters -/

private theorem hc_omega : ZFSet.omega.{u} ∈ heredCardLtIn V (aleph1In V) :=
  omega_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

private theorem hc_prod (hx : x ∈ heredCardLtIn V (aleph1In V))
    (hy : y ∈ heredCardLtIn V (aleph1In V)) : ZFSet.prod x y ∈ heredCardLtIn V (aleph1In V) :=
  prod_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In hx hy

private theorem hc_subset (hx : x ∈ V) (hy : y ∈ heredCardLtIn V (aleph1In V)) (h : x ⊆ y) :
    x ∈ heredCardLtIn V (aleph1In V) :=
  subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In hx hy h

private theorem hc_seqs : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn V (aleph1In V) :=
  finSeqs_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In hc_omega

/-- The parameters are hereditarily countable. -/
theorem prm_hered (n : ℕ) : prm.{u} n ∈ heredCardLtIn V (aleph1In V) := by
  have hw := hc_omega (V := V)
  have hg {α β : Type} [Coded α] [Coded β] (R : α → β → Prop) :
      graph.{u} R ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hs : stepGraph.{u} ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega :=
    fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have h2 := hc_prod hw hw
  have hm := prm_mem (V := V) n
  rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n
  · exact hc_subset hm hw (ZFSet.empty_subset _)
  · exact heredCardLtIn_isTransitive aleph1In_mem isCardinalIn_aleph1In _ hc_seqs tag_mem
  · exact hw
  · exact h2
  · exact hc_subset hm h2 (hg fun (e : ℕ × ℕ) (F : Finset ℕ) ↦ FilterMiller.Good e.1 e.2 F)
  · exact hc_subset hm h2 (hg fun z F : Finset ℕ ↦ code z ∈ F)
  · exact hc_subset hm h2 (hg Ext)
  · exact hc_subset hm h2 (hg fun z z' : Finset ℕ ↦ z ⊆ z')
  · exact hc_subset hm (hc_prod h2 hw) hs
  · exact hc_subset hm h2 (hg fun (i : ℕ) (z : Finset ℕ) ↦ i ∈ z)
  · exact hc_subset hm h2 (hg Below)
  · exact hc_subset hm (hc_prod h2 hw) hs

/-- The constant is hereditarily countable. -/
theorem con_hered : con.{u} ∈ heredCardLtIn V (aleph1In V) := by
  have h (n : ℕ) : pack.{u} n ∈ heredCardLtIn V (aleph1In V) := by
    induction n with
    | zero => exact prm_hered 0
    | succ n ih =>
      exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In
        omega_mem_aleph1In (prm_hered (V := V) (n + 1)) ih
  exact h 10

/-- Codes of pairs of the model are hereditarily countable. -/
theorem cd_hered (h : RealP V p) : cd p ∈ heredCardLtIn V (aleph1In V) :=
  hc_subset h.cd hc_seqs (cd_subset p)

/-! ### Closure of submodels -/

section
variable (hm : Model V θ K) (hc : con.{u} ∈ K)
include hm hc

/-- The parameters belong to the submodel. -/
theorem prm_sub (n : ℕ) : prm.{u} n ∈ K := by
  have h1 {n : ℕ} (h : pack.{u} (n + 1) ∈ K) : prm.{u} (n + 1) ∈ K ∧ pack.{u} n ∈ K :=
    hm.unpair h
  have h10 := h1 (n := 9) hc
  have h9 := h1 h10.2
  have h8 := h1 h9.2
  have h7 := h1 h8.2
  have h6 := h1 h7.2
  have h5 := h1 h6.2
  have h4 := h1 h5.2
  have h3 := h1 h4.2
  have h2 := h1 h3.2
  have h' := h1 h2.2
  rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n
  exacts [h'.2, h'.1, h2.1, h3.1, h4.1, h5.1, h6.1, h7.1, h8.1, h9.1, h10.1, h8.1]

/-- Numbers of finite sets belong to the submodel. -/
theorem en_sub (t : Finset ℕ) : en.{u} t ∈ K :=
  elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hc⟩ (en_mem_omega t)

end

private theorem snoc_empty_inj {s t : Finset ℕ} : snoc ∅ (en.{u} s) = snoc ∅ (en t) ↔ s = t := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ rfl⟩
  have h1 : snoc ∅ (en.{u} s) ∈ cd ⟨{t}, ∅⟩ := h ▸ snoc_empty_mem_cd.mpr rfl
  exact snoc_empty_mem_cd.mp h1

private theorem snoc_tag_inj {s t : Finset ℕ} : snoc tag (en.{u} s) = snoc tag (en t) ↔ s = t := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ rfl⟩
  have h1 : snoc tag (en.{u} s) ∈ cd ⟨∅, {t}⟩ := h ▸ snoc_tag_mem_cd.mpr rfl
  exact snoc_tag_mem_cd.mp h1

private theorem snoc_ne' {s t : Finset ℕ} : snoc ∅ (en.{u} s) ≠ snoc tag (en t) := fun h ↦ by
  have h1 : snoc ∅ (en.{u} s) ∈ cd ⟨∅, {t}⟩ := h ▸ snoc_tag_mem_cd.mpr rfl
  exact snoc_empty_mem_cd.mp h1

/-- A subset of a code is a code if its members are given by the pair. -/
private theorem cd_eq {P : ZFSet.{u} → Prop} (hq : q.Z ⊆ p.Z ∧ q.S ⊆ p.S)
    (h1 : ∀ s ∈ p.Z, P (snoc ∅ (en s)) ↔ s ∈ q.Z) (h2 : ∀ s ∈ p.S, P (snoc tag (en s)) ↔ s ∈ q.S) :
    cd q = ZFSet.sep P (cd p) := by
  ext y
  rw [ZFSet.mem_sep]
  constructor
  · intro hy
    obtain ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩ := (ZFSet.mem_sep.mp hy).2
    · exact ⟨snoc_empty_mem_cd.mpr (hq.1 hs), (h1 s (hq.1 hs)).mpr hs⟩
    · exact ⟨snoc_tag_mem_cd.mpr (hq.2 hs), (h2 s (hq.2 hs)).mpr hs⟩
  · rintro ⟨hy, hP⟩
    obtain ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩ := (ZFSet.mem_sep.mp hy).2
    · exact snoc_empty_mem_cd.mpr ((h1 s hs).mp hP)
    · exact snoc_tag_mem_cd.mpr ((h2 s hs).mp hP)

section
variable (hm : Model V θ K) (hc : con.{u} ∈ K)
include hm hc

/-- The submodel is closed under taking parts above nodes. -/
theorem cd_above (hp : cd p ∈ K) (t : Finset ℕ) : cd (above t p) ∈ K := by
  let P (y : ZFSet.{u}) : Prop := (∃ s ∈ ZFSet.omega, y = snoc ∅ s ∧
    ZFSet.pair (en t) s ∈ prm 10) ∨ ∃ s ∈ ZFSet.omega, y = snoc tag s ∧ ZFSet.pair (en t) s ∈ prm 6
  have hb (s : Finset ℕ) : ZFSet.pair (en.{u} t) (en s) ∈ prm 10 ↔ Below t s := mem_graph
  have he (s : Finset ℕ) : ZFSet.pair (en.{u} t) (en s) ∈ prm 6 ↔ Ext t s := mem_graph
  rw [cd_eq (q := above t p) (p := p) (P := P) ⟨fun _ h ↦ h.1, fun _ h ↦ h.1⟩ (fun s hs ↦ ?_)
    fun s hs ↦ ?_]
  · refine hm.sep hp (R := fun ρ ↦ (∃ s ∈ ρ 1, ρ 0 = snoc (ρ 2) s ∧ ZFSet.pair (ρ 4) s ∈ ρ 5) ∨
      ∃ s ∈ ρ 1, ρ 0 = snoc (ρ 3) s ∧ ZFSet.pair (ρ 4) s ∈ ρ 6)
      ((PureDelta0.bex 1 ((PureDelta0.isSnoc 3 0 1).and (PureDelta0.pair_mem 5 0 6))).or
        (PureDelta0.bex 1 ((PureDelta0.isSnoc 4 0 1).and (PureDelta0.pair_mem 5 0 7))))
      [ZFSet.omega, ∅, tag, en t, prm 10, prm 6] ?_ fun _ _ ↦ Iff.rfl
    have h0 := prm_sub hm hc 0
    have h1 := prm_sub hm hc 1
    have h2 := prm_sub hm hc 2
    have h3 := en_sub hm hc t
    have h4 := prm_sub hm hc 10
    have h5 := prm_sub hm hc 6
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [h2, h0, h1, h3, h4, h5]
  · simp only [P, exists_omega (α := Finset ℕ), snoc_empty_inj, hb, snoc_ne', false_and,
      exists_false, or_false, exists_eq_left']
    exact ⟨fun h ↦ ⟨hs, h⟩, fun h ↦ h.2⟩
  · simp only [P, exists_omega (α := Finset ℕ), snoc_tag_inj, he, (snoc_ne').symm, false_and,
      exists_false, false_or, exists_eq_left']
    exact ⟨fun h ↦ ⟨hs, h⟩, fun h ↦ h.2⟩

/-- The submodel is closed under removing nodes. -/
theorem cd_remove (hp : cd p ∈ K) (t : Finset ℕ) : cd ⟨p.Z, p.S \ {t}⟩ ∈ K := by
  rw [cd_eq (q := ⟨p.Z, p.S \ {t}⟩) (p := p) (P := fun y ↦ ¬ y = snoc tag (en t))
    ⟨fun _ h ↦ h, fun _ h ↦ h.1⟩ (fun s hs ↦ ⟨fun _ ↦ hs, fun _ ↦ snoc_ne'⟩) fun s hs ↦ ?_]
  · refine hm.sep hp (R := fun ρ ↦ ¬ ρ 0 = snoc (ρ 1) (ρ 2)) (PureDelta0.isSnoc 1 2 0).not
      [tag, en t] ?_ fun _ _ ↦ Iff.rfl
    have h1 := prm_sub hm hc 1
    have h3 := en_sub hm hc t
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl)
    exacts [h1, h3]
  · rw [snoc_tag_inj]
    exact ⟨fun h ↦ ⟨hs, h⟩, fun h ↦ h.2⟩

/-- The submodel is closed under replacing the part above a node. -/
theorem cd_join (hp : cd p ∈ K) (hd : cd d ∈ K) (t : Finset ℕ) :
    cd ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩ ∈ K := by
  let P (y : ZFSet.{u}) : Prop := ∃ s ∈ ZFSet.omega, y = snoc tag s ∧ ZFSet.pair (en t) s ∉ prm 6
  have he (s : Finset ℕ) : ZFSet.pair (en.{u} t) (en s) ∈ prm 6 ↔ Ext t s := mem_graph
  have h1 : cd ⟨∅, {s ∈ p.S | ¬ Ext t s}⟩ = ZFSet.sep P (cd p) := by
    refine cd_eq (q := ⟨∅, {s ∈ p.S | ¬ Ext t s}⟩) ⟨Set.empty_subset _, fun _ h ↦ h.1⟩
      (fun s hs ↦ ?_) fun s hs ↦ ?_
    · simp only [P, exists_omega (α := Finset ℕ), snoc_ne', false_and, exists_false]
      exact ⟨fun h ↦ h.elim, fun h ↦ h⟩
    · simp only [P, exists_omega (α := Finset ℕ), snoc_tag_inj, he, exists_eq_left']
      exact ⟨fun h ↦ ⟨hs, h⟩, fun h ↦ h.2⟩
  have h2 : cd ⟨∅, {s ∈ p.S | ¬ Ext t s}⟩ ∈ K := by
    rw [h1]
    refine hm.sep hp (R := fun ρ ↦ ∃ s ∈ ρ 1, ρ 0 = snoc (ρ 2) s ∧ ZFSet.pair (ρ 3) s ∉ ρ 4)
      (PureDelta0.bex 1 ((PureDelta0.isSnoc 3 0 1).and (PureDelta0.pair_mem 4 0 5).not))
      [ZFSet.omega, tag, en t, prm 6] ?_ fun _ _ ↦ Iff.rfl
    have h1 := prm_sub hm hc 1
    have h2 := prm_sub hm hc 2
    have h3 := en_sub hm hc t
    have h5 := prm_sub hm hc 6
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [h2, h1, h3, h5]
  have h3 : cd ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩ = cd ⟨∅, {s ∈ p.S | ¬ Ext t s}⟩ ∪ cd d := by
    ext y
    rw [ZFSet.mem_union]
    simp only [cd, ZFSet.mem_sep]
    constructor
    · rintro ⟨h, ⟨s, hs, rfl⟩ | ⟨s, hs | hs, rfl⟩⟩
      exacts [.inr ⟨h, .inl ⟨s, hs, rfl⟩⟩, .inl ⟨h, .inr ⟨s, hs, rfl⟩⟩,
        .inr ⟨h, .inr ⟨s, hs, rfl⟩⟩]
    · rintro (⟨h, ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩⟩ | ⟨h, ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩⟩)
      exacts [hs.elim, ⟨h, .inr ⟨s, .inl hs, rfl⟩⟩, ⟨h, .inl ⟨s, hs, rfl⟩⟩,
        ⟨h, .inr ⟨s, .inr hs, rfl⟩⟩]
  rw [h3]
  exact elemSubmodel_union_mem hm.mem hm.regular hm.omega hm.elem.2.2 h2 hd

/-- The submodel contains test sequences for its good pairs. -/
theorem exists_test_sub (hd : cd d ∈ K) (hA : 𝒜 ∈ K) (hg : Good V d 𝒜) :
    ∃ t ∈ K, t ∈ heredCardLtIn V (aleph1In V) ∧ TestOn prm (cd d) 𝒜 t := by
  obtain ⟨T, hT, h⟩ := hg.exists_isTest
  let t : ZFSet.{u} := graph fun i j : ℕ ↦ (i, j) ∈ T
  have htV : t ∈ V := graph_mem (by rdef)
  have hts : t ⊆ prm 3 := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have ht : TestOn prm (cd d) 𝒜 t := testOn_iff.mpr (by rwa [pairsOf_graph, dp_cd])
  have hP (n : ℕ) := prm_sub hm hc n
  have hh : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} :=
    fun _ _ hu hv ↦ heredCardLtIn_isTransitive hm.mem hm.regular.1 _ hu hv
  obtain ⟨φ, -, hφ⟩ := (testOn_pure (fun n ↦ n + 3) 1 2 0).and (PureDelta0.subset.{u} 0 6)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => cd d | 1 => 𝒜 | n + 2 => prm n
  have hρ : ∀ i, ρ i ∈ K
    | 0 => hd
    | 1 => hA
    | n + 2 => hP n
  have hm' (x : ZFSet.{u}) (hx : x ∈ heredCardLtIn V θ) :
      Realize {z | z ∈ heredCardLtIn V θ} φ (envCons x ρ) ↔ TestOn prm (cd d) 𝒜 x ∧ x ⊆ prm 3 :=
    hφ _ hh _ fun i ↦ by
      rcases i with _ | i
      · exact hx
      · exact hm.elem.2.2.1 (hρ i)
  have htH : t ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 htV (hm.elem.2.2.1 (hP 3)) hts
  obtain ⟨t', ht', h'⟩ := elemSubmodel_witness hm.elem.2.2 hρ ⟨t, htH, (hm' t htH).mpr ⟨ht, hts⟩⟩
  obtain ⟨h1, h2⟩ := (hm' t' (hm.elem.2.2.1 ht')).mp h'
  exact ⟨t', ht', subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In (hm.trans ht')
    (prm_hered 3) h2, h1⟩

end

/-- A pair wide for a promise of the submodel is wide for the union of the promise and its image
under an isomorphism. -/
theorem good_twin (H : IsoPair V θ K₁ K₂ h) (hc : con.{u} ∈ K₁) (hd : cd d ∈ K₁) (hA : 𝒜 ∈ K₁)
    (hg : Good V d 𝒜) (hr : Rows V (apply h 𝒜)) : Good V d (𝒜 ∪ apply h 𝒜) := by
  have hm := H.model₁
  obtain ⟨t, ht, hth, h1⟩ := exists_test_sub hm hc hd hA hg
  let ρ : ℕ → ZFSet.{u} := fun | 0 => cd d | 1 => 𝒜 | 2 => t | n + 3 => prm n
  have hρ : ∀ i, ρ i ∈ K₁
    | 0 => hd
    | 1 => hA
    | 2 => ht
    | n + 3 => prm_sub hm hc n
  have h2 := (H.transfer (testOn_pure (fun n ↦ n + 3) 0 1 2) hρ).mp h1
  have he : (fun n ↦ apply h (ρ (n + 3))) = prm := funext fun n ↦
    H.fix (prm_sub hm hc n) (prm_hered n)
  have h3 : TestOn prm (cd d) (apply h 𝒜) t := by
    have h4 : TestOn (fun n ↦ apply h (ρ (n + 3))) (apply h (cd d)) (apply h 𝒜) (apply h t) := h2
    rwa [he, H.fix hd (cd_hered hg.real), H.fix ht hth] at h4
  refine ⟨hg.real, hg.rows.union hr, ?_, hg.nonempty⟩
  have h5 := testOn_iff.mp h1
  have h6 := testOn_iff.mp h3
  rw [dp_cd] at h5 h6
  refine IsTest.wide ⟨h5.1, fun a ha ↦ ?_⟩ hg.nonempty
  exact (ZFSet.mem_union.mp ha).elim (h5.2 a) (h6.2 a)

/-! ### Joining promises -/

/-- A pair which is good for a promise is good for the union with another promise, if the families
wide for the first promise are wide for the second one. -/
theorem Good.combine (h : Good V d 𝒜) (hr : Rows V ℬ) (hk : ∀ Y : Set (Finset ℕ), Real V Y →
    Refine Y d.Z → Wide (fam 𝒜) Y → Wide (fam ℬ) Y) : Good V d (𝒜 ∪ ℬ) := by
  refine ⟨h.real, h.rows.union hr, fam_union (𝒜 := 𝒜) (ℬ := ℬ) ▸ wide_union_of fun F hF hf ↦ ?_,
    h.nonempty⟩
  refine hk _ ?_ (.of_subset fun _ h ↦ h.1) fun G hG hg ↦ ?_
  · have h1 : Real V d.Z := h.real.Z
    have h2 : Real V (⋃₀ F)ᶜ := real_compl_sUnion hf fun A hA ↦ h.rows.real (hF hA)
    refine STerm.real (T := inside d.Z (⋃₀ F)ᶜ) ?_
    unfold inside
    rdef
  · refine Big.mono (h.wide (F ∪ G) (Set.union_subset hF hG) (hf.union hg)) fun z hz ↦ ?_
    refine ⟨⟨hz.1, fun a ha h' ↦ hz.2 a ha ?_⟩, fun a ha h' ↦ hz.2 a ha ?_⟩
    · exact Set.sUnion_mono Set.subset_union_left h'
    · exact Set.sUnion_mono Set.subset_union_right h'

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
