/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.DowkerInterval
public import TopologyByExample.Theorems.CollectionwiseNormal
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.ShrinkingLemma
import TopologyByExample.Theorems.Paracompactness

/-!
# Collectionwise normality of proximal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Uniformity

namespace TopologyByExample.ProximalSpace

variable {X : Type*} [u : UniformSpace X]

private theorem smaller {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ v : UniformSpace X, (𝓤[v]).IsCountablyGenerated ∧ D ∈ 𝓤[v] ∧ 𝓤[u] ≤ 𝓤[v] := by
  choose g hg hs ht using fun t : ↥(𝓤 X).sets ↦ comp_symm_mem_uniformity_sets t.property
  let V : ℕ → ↥(𝓤 X).sets := Nat.rec ⟨D, hd⟩ fun _ t ↦ ⟨g t, hg t⟩
  let B (n) := (V n).val
  have ha : Antitone B := antitone_nat_of_succ_le fun n _ h ↦
    ht (V n) ⟨_, h, refl_mem_uniformity (hg _)⟩
  let F := ⨅ i, 𝓟 (B i)
  have hb : F.HasAntitoneBasis B := HasAntitoneBasis.iInf_principal ha
  have hle : 𝓤 X ≤ F := le_iInf fun i ↦ le_principal_iff.mpr (V i).property
  have symm (R : SetRel X X) (hr : R ∈ F) : Prod.swap ⁻¹' R ∈ F := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hr
    have := hs (V i)
    exact mem_of_superset (hb.mem (i+1)) fun _ h ↦ hi (ha (Nat.le_succ i) (SetRel.symm _ h))
  have comp (R : SetRel X X) (hr : R ∈ F) : ∃ t ∈ F, SetRel.comp t t ⊆ R := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hr
    exact ⟨_, hb.mem (i+1), (ht (V i)).trans hi⟩
  let v := UniformSpace.Core.mk' F (fun _ h _ ↦ refl_mem_uniformity (hle h)) symm comp
  exact ⟨.ofCore v, hb.toHasBasis.isCountablyGenerated, hb.mem 0, hle⟩

private theorem cells_aux [(𝓤 X).IsCountablyGenerated] {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ c : X → Set X, (∀ z, ∀ a ∈ c z, ∀ b ∈ c z, (a,b) ∈ D) ∧
      ∀ (x : X) (l : Ultrafilter X), (l : Filter X) ≤ 𝓝 x →
        ∃ C : Set X, x ∈ C ∧ ∀ᶠ z in (l : Filter X), c z = C := by
  classical
  have : PseudoMetrizableSpace X := UniformSpace.pseudoMetrizableSpace
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨E, he, ho, hs, ht⟩ := comp_open_symm_mem_uniformity_sets hd
  let U (x : X) := {y | (x,y) ∈ E}
  obtain ⟨ι, V, hv, hc, hl, hsub⟩ := ParacompactSpace.locallyFinite_refinement X U
    (fun _ ↦ ho.preimage (continuous_const.prodMk continuous_id))
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, refl_mem_uniformity he⟩)
  obtain ⟨K, hk, hcl, hkv⟩ := exists_iUnion_eq_closed_subset hv hl.point_finite hc
  choose i hi using fun z ↦ mem_iUnion.mp (hk.symm ▸ mem_univ z : z ∈ ⋃ i, K i)
  refine ⟨K ∘ i, fun z a ha b hb ↦ ?_, fun x l hx ↦ ?_⟩
  · obtain ⟨y, hy⟩ := hsub (i z)
    exact ht ⟨y, SetRel.symm _ (hy (hkv _ ha)), hy (hkv _ hb)⟩
  obtain ⟨W, hw, hf⟩ := hl x
  have hi' : ∀ᶠ z in (l : Filter X), ∃ j ∈ {j | (V j ∩ W).Nonempty}, i z = j :=
    (show ∀ᶠ z in (l : Filter X), z ∈ W from hx hw).mono fun z hz ↦
      ⟨i z, ⟨z, hkv _ (hi z), hz⟩, rfl⟩
  obtain ⟨j, -, hj⟩ := hf.frequently_exists.mp hi'.frequently
  have hj' := Ultrafilter.frequently_iff_eventually.mp hj
  refine ⟨K j, (hcl j).mem_of_tendsto (tendsto_id.mono_right hx) ?_, ?_⟩
  · exact hj'.mono fun z hz ↦ hz ▸ hi z
  exact hj'.mono fun z hz ↦ congrArg K hz

private theorem cells {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ c : X → Set X, (∀ z, ∀ a ∈ c z, ∀ b ∈ c z, (a,b) ∈ D) ∧
      ∀ (x : X) (l : Ultrafilter X), (l : Filter X) ≤ 𝓝 x →
        ∃ C : Set X, x ∈ C ∧ ∀ᶠ z in (l : Filter X), c z = C := by
  obtain ⟨v, hv, hd', hle⟩ := smaller hd
  obtain ⟨c, hc, hl⟩ := @cells_aux X v hv D hd'
  refine ⟨c, hc, fun x l hx ↦ hl x l (hx.trans ?_)⟩
  rw [@nhds_eq_comap_uniformity X u x, @nhds_eq_comap_uniformity X v x]
  exact comap_mono hle

section

variable {ι : Type*} {A : Type*}

private def legal (F : ι → Set A) (n : ℕ) (h : Fin n → ι × A)
    (C : Set A) (a : ι × A) : Prop :=
  a.2 ∈ C ∧ a.2 ∈ F a.1 ∧ ∀ j : Fin n, j.val + 1 = n → (h j).1 ≠ a.1

private def run (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (z : A) : ℕ → ι × A :=
  Nat.lt_wfRel.wf.fix (fun n (h : ∀ i < n, ι × A) ↦ f n (fun i ↦ h i i.isLt) z)

private theorem run_eq (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (z : A) (n : ℕ) :
    run f z n = f n (past (run f z) n) z := WellFounded.fix_eq _ _ _

private theorem past_eq {s : A → ℕ → ι × A} {r : ℕ → ι × A} {l : Filter A}
    {n : ℕ} (h : ∀ i < n, ∀ᶠ z in l, s z i = r i) :
    ∀ᶠ z in l, past (s z) n = past r n := by
  have he := eventually_all.mpr (fun i : Fin n ↦ h i i.isLt)
  exact he.mono fun _ hz ↦ funext hz

private theorem stable (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (l : Filter A)
    (hf : ∀ n h, ∃ a, ∀ᶠ z in l, f n h z = a) :
    ∃ r : ℕ → ι × A, ∀ n, ∀ᶠ z in l, run f z n = r n := by
  choose g hg using hf
  let r := run (fun n h _ ↦ g n h)
  by_cases h : Nonempty A
  · let x := Classical.arbitrary A
    refine ⟨r x, fun n ↦ ?_⟩
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      filter_upwards [past_eq ih, hg n (past (r x) n)] with z hz he
      rw [run_eq f, hz, he]
      exact (run_eq (fun n h _ ↦ g n h) x n).symm
  let a := g 0 Fin.elim0
  exact (h ⟨a.2⟩).elim

private def terminal (s : A → ℕ → ι × A) (good : A → ℕ → Prop) (i : ι) : Set A :=
  {z | ∃ m, (∀ j < m + 1, good z j) ∧ ¬ good z (m+1) ∧ (s z m).1 = i}

private theorem unique (s : A → ℕ → ι × A) (good : A → ℕ → Prop) :
    Pairwise fun i j ↦ Disjoint (terminal s good i) (terminal s good j) := by
  intro i j h
  refine disjoint_left.mpr ?_
  rintro z ⟨m, hm, hm', rfl⟩ ⟨n, hn, hn', rfl⟩
  rcases lt_trichotomy m n with hlt | he | hgt
  · exact hm' (hn _ (Nat.succ_lt_succ hlt))
  · exact h (he ▸ rfl)
  exact hn' (hm _ (Nat.succ_lt_succ hgt))

end

section

variable {ι : Type*} {A : Type*} [TopologicalSpace A]

private theorem expand [Nonempty ι] [Nonempty A] (F : ι → Set A)
    (c : (n : ℕ) → (Fin n → ι × A) → A → Set A)
    (hc : ∀ n h x (l : Ultrafilter A), (l : Filter A) ≤ 𝓝 x →
      ∃ C, x ∈ C ∧ ∀ᶠ z in (l : Filter A), c n h z = C)
    (stop : ∀ (x : A) (s : ℕ → ι × A) (C : ℕ → Set A),
      (∀ n, x ∈ C n) → (∀ n, ∃ z, c n (past s n) z = C n) →
      ¬∀ n, legal F n (past s n) (C n) (s n)) :
    ∃ U : ι → Set A, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  classical
  choose! g hg using fun n h C (h' : ∃ a, legal F n h C a) ↦ h'
  let f (n : ℕ) (h : Fin n → ι × A) (z : A) := g n h (c n h z)
  let s := run f
  let good (z : A) (n : ℕ) := legal F n (past (s z) n) (c n (past (s z) n) z) (s z n)
  refine ⟨fun i ↦ interior (terminal s good i), fun _ ↦ isOpen_interior, ?_,
    fun _ _ h ↦ (unique s good h).mono interior_subset interior_subset⟩
  intro i x hx
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_iff_ultrafilter.mpr
  intro l hl
  choose B hb he using fun n h ↦ hc n h x l hl
  obtain ⟨r, hr⟩ := stable f (l : Filter A) fun n h ↦
    ⟨g n h (B n h), (he n h).mono fun z hz ↦ congrArg (g n h) hz⟩
  let C (n) := B n (past r n)
  let P (n) := legal F n (past r n) (C n) (r n)
  have hr' (n) : ∀ᶠ z in (l : Filter A), past (s z) n = past r n ∧
      c n (past (s z) n) z = C n ∧ s z n = r n := by
    have hh : ∀ᶠ z in (l : Filter A), past (s z) n = past r n :=
      past_eq fun i _ ↦ hr i
    filter_upwards [hh, he n (past r n), hr n] with z hz hz' hz''
    exact ⟨hz, by rw [hz]; exact hz', hz''⟩
  have hP (n) : ∀ᶠ z in (l : Filter A), good z n ↔ P n := by
    filter_upwards [hr' n] with z hz
    unfold good P
    rw [hz.2.1, hz.1, hz.2.2]
  have hfail : ∃ n, ¬P n := not_forall.mp (stop x r C (fun _ ↦ hb _ _)
    (fun _ ↦ (he _ _).exists))
  have hfirst := Nat.find_spec hfail
  have hprev : ∃ j : Fin (Nat.find hfail), j.val + 1 = Nat.find hfail ∧
      (past r (Nat.find hfail) j).1 = i := by
    by_contra! hn
    let n := Nat.find hfail
    have hlegal : legal F n (past r n) (C n) (i,x) := ⟨hb _ _, hx, hn⟩
    obtain ⟨z, hz, hz', hz''⟩ := (hr' n).exists
    have hgr : r n = g n (past r n) (C n) := by
      rw [← hz'']
      change run f z n = _
      rw [run_eq]
      change g n (past (s z) n) (c n (past (s z) n) z) = _
      rw [hz', hz]
    apply hfirst
    change legal F n (past r n) (C n) (r n)
    rw [hgr]
    exact hg _ _ _ ⟨_, hlegal⟩
  obtain ⟨j, hj, hj'⟩ := hprev
  have hgood : ∀ᶠ z in (l : Filter A), ∀ m ∈ Iio (Nat.find hfail), good z m :=
    (eventually_all_finite (finite_Iio _)).mpr fun m hm ↦
      (hP m).mono fun _ he ↦ he.mpr (not_not.mp (Nat.find_min hfail hm))
  change ∀ᶠ z in (l : Filter A), z ∈ terminal s good i
  filter_upwards [hgood, hP (Nat.find hfail), hr j.val] with z hz hn hz'
  refine ⟨j.val, ?_, ?_, ?_⟩
  · rw [hj]
    exact hz
  · rw [hj]
    exact mt hn.mp hfirst
  change (run f z j.val).1 = i
  rw [hz']
  exact hj'

end

section

variable {A : Type*} [TopologicalSpace A]

/-- The proximal strategy prevents an infinite play alternating between
different members of a discrete family. -/
theorem collectionwise [h : ProximalSpace A] : CollectionwiseNormalSpace A := by
  classical
  obtain ⟨v, he, D, hd, hw⟩ := h.out
  subst_vars
  constructor
  intro S _ hS
  rcases isEmpty_or_nonempty A with ha | ha
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ x ↦ isEmptyElim x, fun _ _ _ ↦ disjoint_empty _⟩
  rcases isEmpty_or_nonempty S with hs | hs
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun s ↦ isEmptyElim s, fun _ _ _ ↦ disjoint_empty _⟩
  choose E hE hsym ht using fun n t ↦ comp_symm_mem_uniformity_sets (hd n t)
  let prev (n : ℕ) (t : Fin n → A) :=
    match n with
    | 0 => E 0 Fin.elim0
    | n + 1 => E n (t ∘ Fin.castSucc)
  have hprev (n : ℕ) (t : Fin n → A) : prev n t ∈ 𝓤 A := by
    cases n <;> exact hE _ _
  choose c hc hl using fun n t ↦ cells (inter_mem (hE n t) (hprev n t))
  refine expand (fun s : S ↦ s.val) (fun n t ↦ c n (Prod.snd ∘ t)) (fun _ _ ↦ hl _ _) ?_
  intro x s C hx hh hgood
  let y := Prod.snd ∘ s
  have hy (n) : (y n, x) ∈ E n (past y n) ∩ prev n (past y n) := by
    obtain ⟨z, hz⟩ := hh n
    exact hc _ _ z _ (hz.symm ▸ (hgood n).1) _ (hz.symm ▸ hx n)
  have step (n) : (y n, y (n+1)) ∈ D n (past y n) := by
    have := hsym n (past y n)
    exact ht n _ ⟨x, (hy n).1, SetRel.symm _ (hy (n+1)).2⟩
  obtain ⟨a, hy'⟩ := hw y step x fun n ↦ ht n _ ⟨x, (hy n).1, refl_mem_uniformity (hE _ _)⟩
  obtain ⟨U, hu, ha, hdis⟩ := hS a
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hy' (hu.mem_nhds ha))
  exact (hgood (n+1)).2.2 (Fin.last n) rfl (hdis (s n).1 (s (n+1)).1
    ⟨y n, hn n le_rfl, (hgood n).2.1⟩ ⟨y (n+1), hn _ (Nat.le_succ n), (hgood (n+1)).2.1⟩)

/-- Apply the normality criterion to the product with the unit interval. -/
theorem countablyParacompact [h : ProximalSpace A] : CountablyParacompactSpace A := by
  have : ProximalSpace (A × unitInterval) := h.prod of_pseudometrizable
  have : CollectionwiseNormalSpace (A × unitInterval) := collectionwise
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end

end TopologyByExample.ProximalSpace
