/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# A first-countable `T₁` space with a weak uniform base that is not quasi-developable

Let `𝒳` be an almost disjoint family of countably infinite sets. The sets of all members of `𝒳` that
contain a given finite set form a weak uniform base of a first-countable `T₁` topology on `𝒳`. A
quasi-development of `𝒳` gives a relation between finite sets and natural numbers. There are
`𝔠` restrictions of such relations to countable sets, and each of them is coded by points of the
ground set `K`. A member of `𝒳` consists of codes of larger and larger restrictions of one relation,
so members for different relations are almost disjoint. The codes are chosen so that each
number related to a finite subset of the member `P` is related to a subset of `P` that omits
a given point. The remaining members of `𝒳` contain a given finite subset of `K` and no other
points of `K`.

This answers a question of C. E. Aull (Problem B12 in *Problems from Topology Proceedings*) for `T₁`
spaces. The space is not Hausdorff.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointBlackBox

open PearlTopologyProceedings1

/-! ### Codes of countable restrictions -/

/-- The ground set. -/
private abbrev K : Type := ℕ → Bool

/-- Relations between finite sets and numbers. -/
private abbrev Rel : Type := Set (Finset K × ℕ)

/-- The restriction of a relation to the subsets of a set. -/
private def res (c : Rel) (N : Set K) : Rel := {q ∈ c | (q.1 : Set K) ⊆ N}

private theorem res_mono (c : Rel) {M N : Set K} (h : M ⊆ N) : res c M ⊆ res c N :=
  fun _ hq ↦ ⟨hq.1, hq.2.trans h⟩

private theorem countable_res (c : Rel) {N : Set K} (hN : N.Countable) : (res c N).Countable := by
  have h : {F : Finset K | (F : Set K) ⊆ N}.Countable := by
    refine ((countable_ofPred_finite_subset hN).preimage_of_injOn
      (f := fun F : Finset K ↦ (F : Set K)) Finset.coe_injective.injOn).mono fun F hF ↦ ?_
    exact And.intro F.finite_toSet hF
  refine (h.prod (countable_univ (α := ℕ))).mono fun q hq ↦ ?_
  exact And.intro hq.2 (mem_univ q.2)

private theorem mk_countable_sets {α : Type} (h : #α ≤ 𝔠) : #{s : Set α // s.Countable} ≤ 𝔠 := by
  have h1 : #{s : Set α // #s ≤ ℵ₀} ≤ max #α ℵ₀ ^ ℵ₀ := mk_bounded_set_le α ℵ₀
  have h2 : #{s : Set α // s.Countable} = #{s : Set α // #s ≤ ℵ₀} :=
    mk_congr (Equiv.subtypeEquivRight fun _ ↦ le_aleph0_iff_set_countable.symm)
  rw [h2]
  refine h1.trans ((power_le_power_right (max_le h aleph0_le_continuum)).trans ?_)
  rw [continuum_power_aleph0]

private theorem mk_K : #K = 𝔠 := by simp

/-- Each pair of a countable set and a countable relation has a code outside the set. -/
private theorem exists_codes : ∃ code : K → Set K × Rel, ∀ (N : Set K) (e : Rel), N.Countable →
    e.Countable → ∃ b ∉ N, code b = (N, e) := by
  let P : Type := {s : Set K // s.Countable} × {e : Rel // e.Countable}
  have hP : #(P × K) ≤ #K := by
    have h1 : #{s : Set K // s.Countable} ≤ 𝔠 := mk_countable_sets mk_K.le
    have h2 : #{e : Rel // e.Countable} ≤ 𝔠 := mk_countable_sets (by simp)
    simp only [P, mk_prod, lift_id, mk_K]
    refine (mul_le_mul' (mul_le_mul' h1 h2) le_rfl).trans ?_
    rw [continuum_mul_self, continuum_mul_self]
  have : Nonempty (P × K) := ⟨(⟨∅, countable_empty⟩, ⟨∅, countable_empty⟩), fun _ ↦ false⟩
  obtain ⟨i⟩ := Cardinal.le_def _ _ |>.mp hP
  let φ : K → P × K := Function.invFun i
  have hφ (q : P × K) : φ (i q) = q := Function.leftInverse_invFun i.injective q
  refine ⟨fun b ↦ ((φ b).1.1.val, (φ b).1.2.val), fun N e hN he ↦ ?_⟩
  by_contra! hall
  have hsub : range (fun x : K ↦ i ((⟨N, hN⟩, ⟨e, he⟩), x)) ⊆ N := by
    rintro _ ⟨x, rfl⟩
    by_contra hx
    exact hall _ hx (by simp [hφ])
  have hinj : Function.Injective fun x : K ↦ i ((⟨N, hN⟩, ⟨e, he⟩), x) := fun x y h ↦
    (Prod.ext_iff.mp (i.injective h)).2
  have hle : #K ≤ ℵ₀ := by
    rw [← mk_range_eq _ hinj]
    exact le_aleph0_iff_set_countable.mpr (hN.mono hsub)
  exact hle.not_gt (mk_K ▸ aleph0_lt_continuum)

variable (code : K → Set K × Rel)

/-- A countably infinite set of codes each of which is extended by almost all of the others. -/
private def Coherent (P : Set K) : Prop :=
  P.Infinite ∧ (∀ b ∈ P, {b' ∈ P | ¬ (b ∈ (code b').1 ∧ code b ≤ code b')}.Finite) ∧ P.Countable

/-- The union of the coded pairs. -/
private def lim (P : Set K) : Set K × Rel := ⨆ b ∈ P, code b

/-- Each number related to a subset of `P` is related to a subset without a given point. -/
private def Recurrent (e : Rel) (P : Set K) : Prop :=
  ∀ n, (∃ F : Finset K, (F : Set K) ⊆ P ∧ (F, n) ∈ e) →
    ∀ b, ∃ F : Finset K, (F : Set K) ⊆ P ∧ b ∉ F ∧ (F, n) ∈ e

variable {code}

private theorem Coherent.exists_ge {P : Set K} (h : Coherent code P) {Q : Set K} (hQ : Q.Infinite)
    (hQP : Q ⊆ P) {b : K} (hb : b ∈ P) : ∃ b' ∈ Q, b ∈ (code b').1 ∧ code b ≤ code b' := by
  by_contra! hall
  exact hQ ((h.2.1 b hb).subset fun b' hb' ↦ ⟨hQP hb', fun h ↦ hall b' hb' h.1 h.2⟩)

private theorem Coherent.lim_le {P Q : Set K} (h : Coherent code P) (hi : (P ∩ Q).Infinite) :
    lim code P ≤ lim code Q := by
  refine iSup₂_le fun b hb ↦ ?_
  obtain ⟨b', hb', -, hle⟩ := h.exists_ge hi inter_subset_left hb
  exact hle.trans (le_iSup₂ (f := fun b (_ : b ∈ Q) ↦ code b) b' hb'.2)

private theorem Coherent.subset_lim {P : Set K} (h : Coherent code P) : P ⊆ (lim code P).1 := by
  intro b hb
  obtain ⟨b', hb', hbb, -⟩ := h.exists_ge h.1 Subset.rfl hb
  exact (le_iSup₂ (f := fun b (_ : b ∈ P) ↦ code b) b' hb').1 hbb

private theorem Coherent.exists_subset {P : Set K} (h : Coherent code P) (F : Finset K)
    (hF : (F : Set K) ⊆ (lim code P).1) : ∃ b ∈ P, (F : Set K) ⊆ (code b).1 := by
  have h1 (x : K) (hx : x ∈ F) : ∃ b ∈ P, x ∈ (code b).1 := by
    have := hF hx
    simp only [lim, Prod.fst_iSup, iSup_eq_iUnion, mem_iUnion] at this
    obtain ⟨b, hb, hxb⟩ := this
    exact ⟨b, hb, hxb⟩
  choose! β hβ hxβ using h1
  have hfin : (⋃ x ∈ F, {b' ∈ P | ¬ (β x ∈ (code b').1 ∧ code (β x) ≤ code b')}).Finite :=
    F.finite_toSet.biUnion fun x hx ↦ h.2.1 (β x) (hβ x hx)
  obtain ⟨b, hb, hnot⟩ := h.1.exists_notMem_finite hfin
  refine ⟨b, hb, fun x hx ↦ ?_⟩
  by_contra hxb
  refine hnot (mem_iUnion₂.mpr ⟨x, hx, hb, fun hle ↦ hxb (hle.2.1 (hxβ x hx))⟩)

/-- The limit of codes of restrictions of `c` is a code of a restriction of `c`. -/
private theorem Coherent.lim_eq {P : Set K} (h : Coherent code P) {c : Rel}
    (hc : ∀ b ∈ P, (code b).2 = res c (code b).1) : (lim code P).2 = res c (lim code P).1 := by
  refine subset_antisymm ?_ ?_
  · simp only [lim, Prod.snd_iSup, Prod.fst_iSup]
    refine iSup₂_le fun b hb ↦ ?_
    rw [hc b hb]
    exact res_mono c (le_iSup₂ (f := fun b (_ : b ∈ P) ↦ (code b).1) b hb)
  · rintro q ⟨hq, hqs⟩
    obtain ⟨b, hb, hqb⟩ := h.exists_subset q.1 hqs
    have hle : code b ≤ lim code P := le_iSup₂ (f := fun b (_ : b ∈ P) ↦ code b) b hb
    refine hle.2 ?_
    rw [hc b hb]
    exact ⟨hq, hqb⟩

/-- For each relation there is a recurrent set of codes of its restrictions. -/
private theorem exists_recurrent
    (hcode : ∀ (N : Set K) (e : Rel), N.Countable → e.Countable → ∃ b ∉ N, code b = (N, e))
    (c : Rel) : ∃ P, Coherent code P ∧ Recurrent c P ∧ ∀ b ∈ P, (code b).2 = res c (code b).1 := by
  classical
  let T (D : Set K) : Set K :=
    {b | (code b).1.Countable ∧ D ⊆ (code b).1 ∧ (code b).2 = res c (code b).1 ∧ b ∉ (code b).1}
  have hT (D : Set K) (hD : D.Countable) : (T D).Nonempty := by
    obtain ⟨b, hb, h⟩ := hcode D (res c D) hD (countable_res c hD)
    refine ⟨b, ?_⟩
    simp only [T, mem_ofPred_eq, h]
    exact ⟨hD, Subset.rfl, trivial, hb⟩
  have hTa {D E : Set K} (h : D ⊆ E) : T E ⊆ T D := fun b hb ↦ ⟨hb.1, h.trans hb.2.1, hb.2.2⟩
  -- a countable set that decides which numbers occur
  have hsmall (n : ℕ) : ∃ D : Set K, D.Countable ∧ ((∃ F : Finset K, (F : Set K) ⊆ T D ∧
      (F, n) ∈ c) → ∀ E : Set K, E.Countable → ∃ F : Finset K, (F : Set K) ⊆ T E ∧ (F, n) ∈ c) := by
    by_cases h : ∀ E : Set K, E.Countable → ∃ F : Finset K, (F : Set K) ⊆ T E ∧ (F, n) ∈ c
    · exact ⟨∅, countable_empty, fun _ ↦ h⟩
    · push Not at h
      obtain ⟨E, hE, h⟩ := h
      exact ⟨E, hE, fun ⟨F, hF, hn⟩ ↦ (h F hF hn).elim⟩
  choose D₀ hD₀ hD₀s using hsmall
  let D : Set K := ⋃ n, D₀ n
  have hD : D.Countable := countable_iUnion hD₀
  -- the next block
  have hstep (E : Set K) (n : ℕ) : ∃ F : Finset K, E.Countable → D ⊆ E →
      F.Nonempty ∧ (F : Set K) ⊆ T E ∧
      ((∃ G : Finset K, (G : Set K) ⊆ T D ∧ (G, n) ∈ c) → ∃ G ⊆ F, (G, n) ∈ c) := by
    by_cases hE : E.Countable
    swap
    · exact ⟨∅, fun h ↦ (hE h).elim⟩
    obtain ⟨b, hb⟩ := hT E hE
    by_cases hn : ∃ G : Finset K, (G : Set K) ⊆ T D ∧ (G, n) ∈ c
    · obtain ⟨G, hG, hGn⟩ := hn
      obtain ⟨F, hF, hFn⟩ := hD₀s n ⟨G, hG.trans (hTa (subset_iUnion D₀ n)), hGn⟩ E hE
      refine ⟨insert b F, fun _ _ ↦ ⟨F.insert_nonempty b, ?_, fun _ ↦ ⟨F, F.subset_insert b, hFn⟩⟩⟩
      rw [Finset.coe_insert]
      exact insert_subset hb hF
    · refine ⟨{b}, fun _ _ ↦ ⟨Finset.singleton_nonempty b, ?_, fun h ↦ (hn h).elim⟩⟩
      rw [Finset.coe_singleton]
      exact singleton_subset_iff.mpr hb
  choose Φ hΦ using hstep
  let σ (m : ℕ) : ℕ := m.unpair.1
  let E : ℕ → Set K := fun m ↦ Nat.rec D
    (fun m E ↦ E ∪ ⋃ b ∈ Φ E (σ m), insert b (code b).1) m
  have hE0 : E 0 = D := rfl
  have hE1 (m : ℕ) : E (m + 1) = E m ∪ ⋃ b ∈ Φ (E m) (σ m), insert b (code b).1 := rfl
  have hEm : Monotone E := monotone_nat_of_le_succ fun m ↦ by
    rw [hE1]
    exact subset_union_left
  have hDE (m : ℕ) : D ⊆ E m := hEm (Nat.zero_le m)
  have hEc (m : ℕ) : (E m).Countable := by
    induction m with
    | zero => exact hD
    | succ m ih =>
      rw [hE1]
      refine ih.union ((Finset.countable_toSet _).biUnion fun b hb ↦ ?_)
      exact ((hΦ (E m) (σ m) ih (hDE m)).2.1 hb).1.insert b
  let F (m : ℕ) : Finset K := Φ (E m) (σ m)
  have hF (m : ℕ) := hΦ (E m) (σ m) (hEc m) (hDE m)
  -- later blocks extend earlier ones
  have hlt {j m : ℕ} (hjm : j < m) {b b' : K} (hb : b ∈ F j) (hb' : b' ∈ F m) :
      insert b (code b).1 ⊆ (code b').1 := by
    refine Subset.trans ?_ ((hF m).2.1 hb').2.1
    refine Subset.trans ?_ (hEm (Nat.succ_le_of_lt hjm))
    rw [hE1]
    exact (subset_biUnion_of_mem (u := fun b ↦ insert b (code b).1) hb).trans subset_union_right
  have hne {j m : ℕ} (hjm : j < m) {b b' : K} (hb : b ∈ F j) (hb' : b' ∈ F m) : b ≠ b' := by
    rintro rfl
    exact ((hF m).2.1 hb').2.2.2 (hlt hjm hb hb' (mem_insert b _))
  let P : Set K := ⋃ m, (F m : Set K)
  have hFP (m : ℕ) : (F m : Set K) ⊆ P := subset_iUnion (fun m ↦ (F m : Set K)) m
  have hPT : P ⊆ T D := iUnion_subset fun m ↦ (hF m).2.1.trans (hTa (hDE m))
  refine ⟨P, ⟨?_, ?_, countable_iUnion fun m ↦ (F m).countable_toSet⟩, ?_,
    fun b hb ↦ (hPT hb).2.2.1⟩
  · choose b hb using fun m ↦ (hF m).1
    refine infinite_of_injective_forall_mem (f := b) (fun i j hij ↦ ?_) fun m ↦ hFP m (hb m)
    rcases lt_trichotomy i j with h | h | h
    exacts [(hne h (hb i) (hb j) hij).elim, h, (hne h (hb j) (hb i) hij.symm).elim]
  · intro b hb
    obtain ⟨j, hj⟩ := mem_iUnion.mp hb
    refine ((finite_Iic j).biUnion fun m _ ↦ (F m).finite_toSet).subset ?_
    rintro b' ⟨hb', hnot⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hb'
    refine mem_iUnion₂.mpr ⟨m, mem_Iic.mpr (not_lt.mp fun hjm ↦ hnot ?_), hm⟩
    have h := hlt hjm hj hm
    refine ⟨h (mem_insert b _), (subset_insert b _).trans h, ?_⟩
    rw [(hPT hb).2.2.1, (hPT hb').2.2.1]
    exact res_mono c ((subset_insert b _).trans h)
  · rintro n ⟨G, hG, hGn⟩ b
    have hocc (m : ℕ) (hm : σ m = n) : ∃ G ⊆ F m, (G, n) ∈ c := by
      exact hm ▸ (hF m).2.2 (hm ▸ ⟨G, hG.trans hPT, hGn⟩)
    obtain ⟨m, hm, hbm⟩ : ∃ m, σ m = n ∧ b ∉ F m := by
      by_cases hb : ∃ j, b ∈ F j
      · obtain ⟨j, hj⟩ := hb
        refine ⟨Nat.pair n (j + 1), by simp [σ], fun h ↦ ?_⟩
        exact hne (Nat.lt_of_succ_le (Nat.right_le_pair n (j + 1))) hj h rfl
      · exact ⟨Nat.pair n 0, by simp [σ], fun h ↦ hb ⟨_, h⟩⟩
    obtain ⟨G', hG', hn'⟩ := hocc m hm
    exact ⟨G', (Finset.coe_subset.mpr hG').trans (hFP m), fun h ↦ hbm (hG' h), hn'⟩

/-! ### Topologies on almost disjoint families -/

/-- An almost disjoint family of countably infinite sets. -/
private structure Family where
  X : Type
  B : Type
  s : X → Set B
  countable : ∀ x, (s x).Countable
  infinite : ∀ x, (s x).Infinite
  inter : ∀ x y, x ≠ y → (s x ∩ s y).Finite

namespace Family

variable (𝒳 : Family)

/-- The members that contain a finite set. -/
private def box (F : Finset 𝒳.B) : Set 𝒳.X := {x | (F : Set 𝒳.B) ⊆ 𝒳.s x}

private instance : TopologicalSpace 𝒳.X where
  IsOpen U := ∀ x ∈ U, ∃ F, x ∈ 𝒳.box F ∧ 𝒳.box F ⊆ U
  isOpen_univ x _ := ⟨∅, by simp [box], subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    classical
    obtain ⟨F, hF, hFU⟩ := hU x hx.1
    obtain ⟨G, hG, hGV⟩ := hV x hx.2
    refine ⟨F ∪ G, ?_, fun y hy ↦ ?_⟩
    · change ((F ∪ G : Finset 𝒳.B) : Set 𝒳.B) ⊆ 𝒳.s x
      rw [Finset.coe_union]
      exact union_subset hF hG
    · have hy : ((F ∪ G : Finset 𝒳.B) : Set 𝒳.B) ⊆ 𝒳.s y := hy
      rw [Finset.coe_union] at hy
      exact ⟨hFU (subset_union_left.trans hy), hGV (subset_union_right.trans hy)⟩
  isOpen_sUnion S hS x := by
    rintro ⟨U, hU, hx⟩
    obtain ⟨F, hF, hFU⟩ := hS U hU x hx
    exact ⟨F, hF, hFU.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set 𝒳.X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ F, x ∈ 𝒳.box F ∧ 𝒳.box F ⊆ U := Iff.rfl

private theorem isOpen_box (F : Finset 𝒳.B) : IsOpen (𝒳.box F) := fun _ hx ↦ ⟨F, hx, Subset.rfl⟩

private theorem isTopologicalBasis : IsTopologicalBasis (range 𝒳.box) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
  · rintro _ ⟨F, rfl⟩
    exact 𝒳.isOpen_box F
  · obtain ⟨F, hF, hFU⟩ := hU x hx
    exact ⟨_, mem_range_self F, hF, hFU⟩

private theorem t1Space : T1Space 𝒳.X := by
  refine t1Space_iff_exists_open.mpr fun x y hxy ↦ ?_
  obtain ⟨b, hbx, hby⟩ := not_subset.mp fun h : 𝒳.s x ⊆ 𝒳.s y ↦
    𝒳.infinite x ((𝒳.inter x y hxy).subset (subset_inter Subset.rfl h))
  refine ⟨𝒳.box {b}, 𝒳.isOpen_box _, ?_, fun h ↦ hby ?_⟩
  · change (({b} : Finset 𝒳.B) : Set 𝒳.B) ⊆ 𝒳.s x
    simpa using hbx
  · have h : (({b} : Finset 𝒳.B) : Set 𝒳.B) ⊆ 𝒳.s y := h
    simpa using h

private theorem countable_box (x : 𝒳.X) : {F : Finset 𝒳.B | x ∈ 𝒳.box F}.Countable :=
  ((countable_ofPred_finite_subset (𝒳.countable x)).preimage_of_injOn
    (f := fun F : Finset 𝒳.B ↦ (F : Set 𝒳.B)) Finset.coe_injective.injOn).mono
      fun F hF ↦ And.intro F.finite_toSet hF

private theorem firstCountable : FirstCountableTopology 𝒳.X := by
  refine ⟨fun x ↦ HasCountableBasis.isCountablyGenerated (p := fun F ↦ x ∈ 𝒳.box F) (s := 𝒳.box)
    ⟨⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨F, hF, hFU⟩ ↦
      mem_of_superset ((𝒳.isOpen_box F).mem_nhds hF) hFU⟩⟩, 𝒳.countable_box x⟩⟩
  obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨F, hF, hFV⟩ := hV x hx
  exact ⟨F, hF, hFV.trans hVU⟩

private theorem weakUniformBase : HasWeakUniformBase 𝒳.X := by
  refine ⟨_, 𝒳.isTopologicalBasis, fun x H hH hinf hx ↦ ?_⟩
  refine subset_antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr hx)
  by_contra hne
  have hfin : {F : Finset 𝒳.B | (F : Set 𝒳.B) ⊆ 𝒳.s x ∩ 𝒳.s y}.Finite :=
    ((𝒳.inter x y (Ne.symm hne)).finite_subsets.preimage
      (f := fun F : Finset 𝒳.B ↦ (F : Set 𝒳.B)) Finset.coe_injective.injOn)
  refine hinf ((hfin.image 𝒳.box).subset fun U hU ↦ ?_)
  obtain ⟨F, rfl⟩ := hH hU
  exact ⟨F, subset_inter (hx _ hU) (hy _ hU), rfl⟩

end Family

/-! ### The example -/

variable (code) in
/-- The limits of recurrent sets of codes. -/
private abbrev Lims : Type :=
  {l : Set K × Rel // ∃ P, Coherent code P ∧ Recurrent l.2 P ∧ lim code P = l}

/-- The chosen sets of codes. -/
private noncomputable def pick (l : Lims code) : Set K := l.property.choose

private theorem pick_coherent (l : Lims code) : Coherent code (pick l) :=
  l.property.choose_spec.1

private theorem pick_recurrent (l : Lims code) : Recurrent l.val.2 (pick l) :=
  l.property.choose_spec.2.1

private theorem lim_pick (l : Lims code) : lim code (pick l) = l.val :=
  l.property.choose_spec.2.2

private theorem pick_inter {l l' : Lims code} (h : l ≠ l') : (pick l ∩ pick l').Finite := by
  by_contra hinf
  refine h (Subtype.ext ?_)
  rw [← lim_pick l, ← lim_pick l']
  exact le_antisymm ((pick_coherent l).lim_le hinf)
    ((pick_coherent l').lim_le (inter_comm (pick l) (pick l') ▸ hinf))

variable (code) in
/-- The almost disjoint family: the chosen sets and the finite sets with new points added. -/
private noncomputable def fam : Family where
  X := Lims code ⊕ Finset K
  B := K ⊕ Finset K × ℕ
  s
    | .inl l => Sum.inl '' pick l
    | .inr F => Sum.inl '' F ∪ range fun k ↦ Sum.inr (F, k)
  countable := by
    rintro (l | F)
    · exact (pick_coherent l).2.2.image _
    · exact (F.countable_toSet.image _).union (countable_range _)
  infinite := by
    rintro (l | F)
    · exact (pick_coherent l).1.image Sum.inl_injective.injOn
    · refine (infinite_range_of_injective fun i j h ↦ ?_).mono subset_union_right
      simpa using h
  inter := by
    have h (l : Lims code) (F : Finset K) : (Sum.inl '' pick l ∩
        (Sum.inl '' F ∪ range fun k ↦ Sum.inr (F, k)) : Set (K ⊕ Finset K × ℕ)).Finite := by
      refine (F.finite_toSet.image Sum.inl).subset ?_
      rintro _ ⟨⟨b, -, rfl⟩, h | ⟨k, hk⟩⟩
      · exact h
      · cases hk
    rintro (l | F) (l' | F') hne
    · rw [← image_inter Sum.inl_injective]
      exact (pick_inter fun h ↦ hne (congrArg _ h)).image _
    · exact h l F'
    · rw [inter_comm]
      exact h l' F
    · refine (F.finite_toSet.image Sum.inl).subset ?_
      rintro _ ⟨h | ⟨k, rfl⟩, h'⟩
      · exact h
      · rcases h' with ⟨b, -, hb⟩ | ⟨k', hk'⟩
        · cases hb
        · exact (hne (congrArg _ (Prod.ext_iff.mp (Sum.inr.inj hk')).1.symm)).elim

private theorem not_quasiDevelopable
    (hcode : ∀ (N : Set K) (e : Rel), N.Countable → e.Countable → ∃ b ∉ N, code b = (N, e)) :
    ¬ IsQuasiDevelopable (fam code).X := by
  classical
  rintro ⟨𝒢, hG, hq⟩
  let up (F : Finset K) : Finset (fam code).B := F.map ⟨Sum.inl, Sum.inl_injective⟩
  have hup (F : Finset K) : (up F : Set (fam code).B) = Sum.inl '' (F : Set K) :=
    Finset.coe_map _ F
  let c : Rel := {q | ∃ V ∈ 𝒢 q.2, (fam code).box (up q.1) ⊆ V}
  obtain ⟨P, hP, hPr, hPc⟩ := exists_recurrent hcode c
  have hlim := hP.lim_eq hPc
  let l : Lims code := ⟨lim code P, P, hP, fun n ↦ by
    rintro ⟨F, hF, hFn⟩ b
    rw [hlim] at hFn ⊢
    obtain ⟨F', hF', hb, hFn'⟩ := hPr n ⟨F, hF, hFn.1⟩ b
    exact ⟨F', hF', hb, hFn', hF'.trans hP.subset_lim⟩, rfl⟩
  let Q : Set K := pick l
  have hQ : Q ⊆ (lim code P).1 := by
    have := (pick_coherent l).subset_lim
    rwa [lim_pick l] at this
  have hbox (F : Finset K) (hF : (F : Set K) ⊆ Q) :
      (Sum.inl l : (fam code).X) ∈ (fam code).box (up F) := by
    change (up F : Set (fam code).B) ⊆ Sum.inl '' Q
    rw [hup]
    exact image_mono hF
  obtain ⟨b, hb⟩ := (pick_coherent l).1.nonempty
  have hb1 : (({b} : Finset K) : Set K) ⊆ Q := by simpa using hb
  obtain ⟨n, ⟨V, hV, hxV⟩, hstar⟩ := hq (Sum.inl l) _ ((fam code).isOpen_box (up {b})) (hbox _ hb1)
  obtain ⟨F, hF, hFV⟩ := (fam code).isOpen_iff.mp (hG n V hV) _ hxV
  -- the finite set `F` comes from a subset of `Q`
  have hF' : (F : Set (fam code).B) ⊆ Sum.inl '' Q := hF
  obtain ⟨F₀, hF₀, hFF⟩ := subset_image_iff.mp hF'
  have hfin : F₀.Finite :=
    Finite.of_finite_image (F.finite_toSet.subset hFF.le) Sum.inl_injective.injOn
  have hFe : up hfin.toFinset = F := by
    refine Finset.coe_injective ?_
    rw [hup, hfin.coe_toFinset]
    exact hFF
  have hcF : (hfin.toFinset, n) ∈ l.val.2 := by
    change _ ∈ (lim code P).2
    rw [hlim]
    refine ⟨⟨V, hV, ?_⟩, ?_⟩
    · change (fam code).box (up hfin.toFinset) ⊆ V
      rwa [hFe]
    · change ((hfin.toFinset : Finset K) : Set K) ⊆ _
      rw [hfin.coe_toFinset]
      exact hF₀.trans hQ
  obtain ⟨G, hGQ, hbG, hGn⟩ := pick_recurrent l n
    ⟨hfin.toFinset, by rw [hfin.coe_toFinset]; exact hF₀, hcF⟩ b
  have hGn' : (G, n) ∈ (lim code P).2 := hGn
  rw [hlim] at hGn'
  obtain ⟨V', hV', hGV⟩ := hGn'.1
  -- the point that belongs to the finite set `G`
  have hy : (Sum.inr G : (fam code).X) ∈ (fam code).box (up G) := by
    change (up G : Set (fam code).B) ⊆ Sum.inl '' (G : Set K) ∪ _
    rw [hup]
    exact subset_union_left
  have hmem : (Sum.inr G : (fam code).X) ∈ (fam code).box (up {b}) :=
    hstar (mem_sUnion.mpr ⟨V', ⟨hV', hGV (hbox G hGQ)⟩, hGV hy⟩)
  have hsub : (up {b} : Set (fam code).B) ⊆ Sum.inl '' (G : Set K) ∪ range fun k ↦ Sum.inr (G, k) :=
    hmem
  rcases hsub ((hup {b}).ge (mem_image_of_mem _ (by simp : b ∈ (({b} : Finset K) : Set K))))
    with ⟨b', hb', h⟩ | ⟨k, hk⟩
  · exact hbG (Sum.inl_injective h ▸ hb')
  · cases hk

public section

/-- TBE-OP-4325: a first-countable `T₁` space with a weak uniform base need not be
quasi-developable. -/
theorem op4325 : ¬ PearlB12FirstCountableWeakUniformBaseQuasiDev := by
  intro h
  obtain ⟨code, hcode⟩ := exists_codes
  exact not_quasiDevelopable hcode
    (h _ (fam code).t1Space (fam code).firstCountable (fam code).weakUniformBase)

end

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointBlackBox
