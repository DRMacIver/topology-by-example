/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Axioms.SetTheoryFoundation
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Branch indicators with uniform convergence on selected branches

A real vector topology need not be cozero complemented under Martin's
axiom at aleph one. The topology controls a branch indicator uniformly
along a family of aleph one branches of the binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Cardinal TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.BranchVectors

/-- Branches of the binary tree. -/
abbrev Branch := ℕ → Bool

/-- There are aleph one marked branches. -/
abbrev Index := (ℵ₁ : Cardinal.{0}).out

instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff, show #Index = ℵ₁ from mk_out _]
  exact aleph0_lt_aleph_one

/-- An injection specifying the marked branches. -/
def label : Index ↪ Branch := Classical.choice (show #Index ≤ #Branch by
  rw [show #Index = ℵ₁ from mk_out _]
  simpa [Branch, mk_arrow] using aleph_one_le_continuum)

section Category

variable {P : Type} [TopologicalSpace P] [SecondCountableTopology P]

/-- Under Martin's axiom at aleph one, aleph one dense open subsets of a
nonempty compact second countable Hausdorff space have a common point. -/
theorem meet_dense [T2Space P] [CompactSpace P] [Nonempty P]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (G : Index → Set P)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i)) : ∃ x, ∀ i, x ∈ G i := by
  let Q := {s : Set P // IsOpen s ∧ s.Nonempty}
  let W (q : Qᵒᵈ) : Set P := (OrderDual.ofDual q).val
  have op (q) : IsOpen (W q) := (OrderDual.ofDual q).property.1
  have ne (q) : (W q).Nonempty := (OrderDual.ofDual q).property.2
  have : Nonempty Qᵒᵈ := ⟨OrderDual.toDual ⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have ccc : SetTheory.CCC Qᵒᵈ := by
    intro A hA
    have dis : A.PairwiseDisjoint W := by
      intro a ha b hb hn
      refine disjoint_left.mpr fun x hx hy ↦ hA a ha b hb hn ?_
      exact ⟨OrderDual.toDual ⟨W a ∩ W b, (op a).inter (op b), x, hx, hy⟩,
        inter_subset_left, inter_subset_right⟩
    exact dis.countable_of_isOpen (fun i _ ↦ op i) (fun i _ ↦ ne i)
  let D (i : Index) := {q | closure (W q) ⊆ G i}
  have co (i) : IsCofinal (D i) := by
    intro q
    obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (hd i) _ (op q) (ne q)
    obtain ⟨V, hv, hxv, hs⟩ := normal_exists_closure_subset
      isClosed_singleton ((op q).inter (ho i)) (singleton_subset_iff.mpr ⟨hx, hx'⟩)
    exact ⟨OrderDual.toDual ⟨V, hv, x, hxv rfl⟩, hs.trans inter_subset_right,
      subset_closure.trans (hs.trans inter_subset_left)⟩
  obtain ⟨H, ⟨hne, hdir, _⟩, hmeet⟩ :=
    (SetTheory.martinsAxiomKappa_iff_cofinal _).mp hMA _ ccc (range D)
      (forall_mem_range.mpr co) (mk_range_le.trans (mk_out _).le)
  have : Nonempty H := hne.to_subtype
  have hdir' : Directed (· ⊇ ·) (fun q : H ↦ closure (W q.val)) := by
    intro a b
    obtain ⟨c, hc, ha, hb⟩ := hdir a.val a.property b.val b.property
    exact ⟨⟨c, hc⟩, closure_mono ha, closure_mono hb⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ hdir' (fun q ↦ (ne q.val).mono subset_closure) (fun _ ↦ isClosed_closure.isCompact)
    (fun _ ↦ isClosed_closure)
  refine ⟨x, fun i ↦ ?_⟩
  obtain ⟨q, hq, hqi⟩ := hmeet _ (mem_range_self i)
  exact hqi (mem_iInter.mp hx ⟨q, hq⟩)

private theorem core (S : Set P) (hs : ¬S.Countable) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧
      ∀ V : Set P, IsOpen V → (V ∩ K).Nonempty → ¬(V ∩ S ∩ K).Countable := by
  let J := {V : Set P // IsOpen V ∧ (V ∩ S).Countable}
  let U := ⋃ j : J, j.val
  have ho : IsOpen U := isOpen_iUnion fun j ↦ j.property.1
  obtain ⟨a, ha, hcov⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover
    (fun j : J ↦ j.val) (fun j ↦ j.property.1) (Subset.refl U)
  have hc : (U ∩ S).Countable := by
    refine (ha.biUnion (fun j _ ↦ j.property.2)).mono fun x hx ↦ ?_
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcov hx.1)
    exact mem_iUnion₂.mpr ⟨j, hj, hxj, hx.2⟩
  refine ⟨Uᶜ, ho.isClosed_compl, ?_, ?_⟩
  · by_contra h
    have hsub : S ⊆ U ∩ S := fun x hx ↦ ⟨Classical.byContradiction fun hn ↦ h ⟨x, hn⟩, hx⟩
    exact hs (hc.mono hsub)
  · rintro V hv ⟨x, hx, hx'⟩ hh
    have ci : (V ∩ S).Countable := by
      apply (hh.union hc).mono
      intro y hy
      exact (em (y ∈ U)).elim (fun h ↦ Or.inr ⟨h, hy.2⟩) fun h ↦ Or.inl ⟨hy, h⟩
    exact hx' (mem_iUnion.mpr ⟨⟨V, hv, ci⟩, hx⟩)

private theorem generic [T2Space P] [CompactSpace P]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (S : Set P) (hs : ¬S.Countable)
    (t : P → Branch) (ht : Continuous t) (hit : InjOn t S)
    {m : ℕ} (b : Fin m → P → Branch) (hb : ∀ i, Continuous (b i)) :
    ∃ K : Set P, ∃ p : K, p ∈ closure (Subtype.val ⁻¹' S : Set K) ∧
      t p.val ∉ range label ∧ ∀ i, b i p.val ∈ range label →
        ∀ᶠ q : K in 𝓝 p, b i q.val = b i p.val := by
  obtain ⟨K, hk, hne, hK⟩ := core S hs
  have : Nonempty K := hne.to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have hd (V : Set K) (hv : IsOpen V) (hne : V.Nonempty) :
      ¬(V ∩ (Subtype.val ⁻¹' S)).Countable := by
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨x, hx⟩ := hne
    intro hc
    refine hK W hw ⟨x.val, hx, x.property⟩ ((hc.image Subtype.val).mono ?_)
    rintro y ⟨⟨hy, hy'⟩, hyk⟩
    exact ⟨⟨y, hyk⟩, ⟨hy, hy'⟩, rfl⟩
  let F (a : Index) (i : Fin m) := {x : K | b i x.val = label a}
  let G (a : Index) (i : Fin m) := (F a i)ᶜ ∪ interior (F a i)
  have go (a i) : IsOpen (G a i) :=
    (isClosed_eq ((hb i).comp continuous_subtypeVal) continuous_const).isOpen_compl.union
      isOpen_interior
  have gd (a i) : Dense (G a i) := by
    refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
    by_cases h : V ⊆ F a i
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, Or.inr (interior_maximal h hv hx)⟩
    obtain ⟨x, hx, h'⟩ := not_subset.mp h
    exact ⟨x, hx, Or.inl h'⟩
  let T (a : Index) := {x : K | t x.val ≠ label a}
  have to' (a) : IsOpen (T a) :=
    (isClosed_eq (ht.comp continuous_subtypeVal) continuous_const).isOpen_compl
  have td (a) : Dense (T a) := by
    refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
    by_contra hn
    apply hd V hv hne
    have hx (x : K) (h : x ∈ V) : t x.val = label a :=
      Classical.byContradiction fun he ↦ hn ⟨x, h, he⟩
    exact Set.Subsingleton.countable fun x hi y hj ↦ Subtype.ext
      (hit hi.2 hj.2 ((hx x hi.1).trans (hx y hj.1).symm))
  obtain ⟨p, hp⟩ := meet_dense hMA (fun a ↦ T a ∩ ⋂ i, G a i)
    (fun a ↦ (to' a).inter (isOpen_iInter_of_finite (go a)))
    (fun a ↦ by
      apply dense_iff_inter_open.mpr
      intro V hv hne
      obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (td a) V hv hne
      obtain ⟨y, h1, h2⟩ := dense_iff_inter_open.mp (dense_iInter_of_isOpen (go a) (gd a))
        _ (hv.inter (to' a)) ⟨x, hx, hx'⟩
      exact ⟨y, h1.1, h1.2, h2⟩)
  refine ⟨K, p, mem_closure_iff.mpr (fun V hv hx ↦ ?_), ?_, ?_⟩
  · exact ne_empty_iff_nonempty.mp fun he ↦ hd V hv ⟨p, hx⟩ (he.symm ▸ countable_empty)
  · rintro ⟨a, he⟩
    exact (hp a).1 he.symm
  · rintro i ⟨a, he⟩
    have h : p ∈ interior (F a i) := (mem_iInter.mp (hp a).2 i).resolve_left
      (fun hn ↦ hn he.symm)
    exact (eventually_mem_set.mpr (mem_interior_iff_mem_nhds.mp h)).mono fun q hq ↦
      Eq.trans hq he

end Category

/-- Finite binary strings indexed by length. -/
abbrev Node := Σ n : ℕ, Fin n → Bool

/-- A branch restricted to its first n bits. -/
def pref (t : Branch) (n : ℕ) : Fin n → Bool := fun i ↦ t i.val

private theorem pref_eq {t s : Branch} {n : ℕ} :
    pref t n = pref s n ↔ ∀ i < n, t i = s i := by
  exact ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h _ i.isLt⟩

private theorem pref_cont (n : ℕ) : Continuous (fun t ↦ pref t n) :=
  continuous_pi fun i ↦ continuous_apply i.val

/-- The value of a branch indicator at a node. -/
def mass (t : Branch) (q : Node) : ℝ := if pref t q.1 = q.2 then 1 else 0

private theorem mass_cont (q : Node) : Continuous (fun t ↦ mass t q) := by
  have h : Continuous (fun u : Fin q.1 → Bool ↦ if u = q.2 then (1 : ℝ) else 0) :=
    continuous_of_discreteTopology
  exact h.comp (pref_cont q.1)

/-- The indicator read on another branch, as a bounded sequence. -/
def along (t a : Branch) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfBound
    ⟨fun n ↦ mass t ⟨n, pref a n⟩, continuous_of_discreteTopology⟩ 1 (by
      intro n m
      simp only [Real.dist_eq, ContinuousMap.coe_mk, mass]
      split_ifs <;> norm_num)

private theorem along_cont (t a : Branch) (hne : t ≠ a) :
    ContinuousAt (fun s ↦ along s a) t := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  have he : ∀ᶠ s in 𝓝 t, pref s (i + 1) = pref t (i + 1) :=
    (pref_cont _).continuousAt.eventually ((isOpen_discrete {_}).eventually_mem rfl)
  have he' : ∀ᶠ s in 𝓝 t, along s a = along t a := by
    filter_upwards [he] with s hs
    ext n
    change mass s ⟨n, pref a n⟩ = mass t ⟨n, pref a n⟩
    have h : pref s n = pref a n ↔ pref t n = pref a n := by
      by_cases hn : n ≤ i + 1
      · rw [show pref s n = pref t n from
          pref_eq.mpr fun k hk ↦ pref_eq.mp hs k (hk.trans_le hn)]
      have hlt : i < n := by omega
      exact iff_of_false
        (fun h ↦ hi ((pref_eq.mp hs i (Nat.lt_succ_self i)).symm.trans (pref_eq.mp h i hlt)))
        (fun h ↦ hi (pref_eq.mp h i hlt))
    simp only [mass, h]
  exact tendsto_const_nhds.congr' (he'.mono fun _ h ↦ h.symm)

/-- One product coordinate for each node and one bounded sequence for each marked branch. -/
abbrev Ambient := (Node → ℝ) × (Index → ℕ →ᵇ ℝ)

/-- The indicator of a single branch together with its traces. -/
def atom (t : Branch) : Ambient := (mass t, fun i ↦ along t (label i))

/-- The span of branch indicators in the product space. -/
abbrev Space := ↥(Submodule.span ℝ (range atom))

/-- The individual branch indicator in the span. -/
def e (t : Branch) : Space := ⟨atom t, Submodule.subset_span (mem_range_self _)⟩

/-- The topology is induced from a product of real topological vector spaces. -/
theorem tvs : RealVectorTopologySpace Space := vectorTopology

instance : Nontrivial Space :=
  ⟨e (fun _ ↦ true), 0, fun h ↦ by
    have he := congrArg (fun x : Space ↦ x.val.1 ⟨0, pref (fun _ ↦ true) 0⟩) h
    change mass (fun _ ↦ true) ⟨0, pref (fun _ ↦ true) 0⟩ = 0 at he
    simp [mass] at he⟩

private theorem e_cont {t : Branch} (ht : t ∉ range label) : ContinuousAt e t := by
  apply tendsto_subtype_rng.mpr
  exact (continuous_pi mass_cont).continuousAt.prodMk_nhds
    (continuousAt_pi.mpr fun i ↦ along_cont _ _ (fun h ↦ ht ⟨i, h.symm⟩))

/-- Read the mass assigned to the length n prefix of a branch. -/
def read (x : Space) (t : Branch) (n : ℕ) := x.val.1 ⟨n, pref t n⟩

private theorem cont_read (n : ℕ) :
    Continuous (fun p : Space × Branch ↦ read p.1 p.2 n) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  have he : ∀ᶠ z : Space × Branch in 𝓝 p, pref z.2 n = pref p.2 n :=
    ((pref_cont _).comp continuous_snd).continuousAt.eventually
      ((isOpen_discrete {_}).eventually_mem rfl)
  have h : Continuous (fun z : Space × Branch ↦ read z.1 p.2 n) :=
    (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst).fst
  exact (h.tendsto p).congr' (he.mono fun z hz ↦ by simp [read, hz])

private theorem trace (x : Space) (i : Index) (n : ℕ) : x.val.2 i n = read x (label i) n := by
  obtain ⟨x, hx⟩ := x
  change x.2 i n = x.1 ⟨n, pref (label i) n⟩
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨t, rfl⟩ := h; rfl
  | zero => rfl
  | add x y _ _ hx hy => exact congrArg₂ (· + ·) hx hy
  | smul a x _ hx => exact congrArg (a * ·) hx

private theorem child {t u s : Branch} {n : ℕ}
    (hp : pref t n = pref u n) (hn : t n ≠ u n) :
    mass s ⟨n, pref t n⟩ =
      mass s ⟨n + 1, pref t (n + 1)⟩ + mass s ⟨n + 1, pref u (n + 1)⟩ := by
  have step (a : Branch) : pref s (n + 1) = pref a (n + 1) ↔ pref s n = pref a n ∧ s n = a n := by
    simp only [pref_eq, Nat.lt_succ_iff]
    exact ⟨fun h ↦ ⟨fun i hi ↦ h i hi.le, h n le_rfl⟩,
      fun h i hi ↦ hi.eq_or_lt.elim (fun he ↦ he.symm ▸ h.2) (fun he ↦ h.1 i he)⟩
  simp only [mass, step, ← hp]
  have h : s n = t n ∨ s n = u n := by
    cases hs : s n <;> cases ht : t n <;> cases hu : u n <;> simp_all
  rcases h with h | h
  · simp [h, hn]
  · simp [h, hn.symm]

private theorem split_mass (x : Space) {t u : Branch} {n : ℕ}
    (hp : pref t n = pref u n) (hn : t n ≠ u n) :
    read x t n = read x t (n + 1) + read x u (n + 1) := by
  obtain ⟨x, hx⟩ := x
  change x.1 ⟨n, pref t n⟩ = x.1 ⟨n + 1, pref t (n + 1)⟩ + x.1 ⟨n + 1, pref u (n + 1)⟩
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨s, rfl⟩ := h; exact child hp hn
  | zero => exact (zero_add _).symm
  | add x y _ _ hx hy => exact (congrArg₂ (· + ·) hx hy).trans (add_add_add_comm _ _ _ _)
  | smul a x _ hx => exact (congrArg (a * ·) hx).trans (mul_add _ _ _)

private def Good (x : Space) (t : Branch) : Prop :=
  ∀ n, read x t n ∈ Icc (11 / 8 : ℝ) (13 / 8)

private def obstacle : Set Space := {x | ∃ t, ∀ n, 1 ≤ read x t n}ᶜ

private theorem cozero : IsCozero obstacle := by
  let F : Set ((Node → ℝ) × Branch) := {p | ∀ n, 1 ≤ p.1 ⟨n, pref p.2 n⟩}
  have hf : IsClosed F := by
    unfold F
    rw [ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_le continuous_const ?_
    apply continuous_iff_continuousAt.mpr
    intro p
    have he : ∀ᶠ z : (Node → ℝ) × Branch in 𝓝 p, pref z.2 n = pref p.2 n :=
      ((pref_cont _).comp continuous_snd).continuousAt.eventually
        ((isOpen_discrete {_}).eventually_mem rfl)
    exact (((continuous_apply ⟨n, pref p.2 n⟩).comp continuous_fst).tendsto p).congr'
      (he.mono fun z hz ↦ by simp [hz])
  have hz := isZeroSet_of_closed_perfectlyNormal (isClosedMap_fst_of_compactSpace _ hf)
  unfold IsCozero obstacle
  rw [compl_compl]
  convert hz.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ Submodule.span ℝ (range atom))).fst
    using 1
  ext x
  exact ⟨fun ⟨t, ht⟩ ↦ ⟨(x.val.1, t), ht, rfl⟩,
    by rintro ⟨⟨y, t⟩, h, he⟩; change y = x.val.1 at he; subst y; exact ⟨t, h⟩⟩

private theorem chosen {V : Set Space} (hd : Dense (obstacle ∪ V)) (a : Index) :
    ∃ x ∈ V, Good x (label a) := by
  let y := (3 / 2 : ℝ) • e (label a)
  let f (x : Space) := x.val.2 a
  have hf : Continuous f := (continuous_apply a).comp continuous_subtypeVal.snd
  let W := f ⁻¹' Metric.ball (f y) (1 / 8)
  have hw : IsOpen W := Metric.isOpen_ball.preimage hf
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp hd W hw ⟨y, Metric.mem_ball_self (by norm_num)⟩
  have hg : Good x (label a) := by
    intro n
    have h := (BoundedContinuousFunction.dist_coe_le_dist n).trans_lt
      (show dist (f x) (f y) < 1 / 8 from hx)
    have he : f y n = 3 / 2 := by
      change (3 / 2 : ℝ) * mass (label a) ⟨n, pref (label a) n⟩ = _
      simp [mass]
    rw [he, Real.dist_eq, abs_lt] at h
    rw [← trace]
    change f x n ∈ Icc (11 / 8 : ℝ) (13 / 8)
    constructor <;> linarith [h.1, h.2]
  refine ⟨x, hx'.resolve_left (fun hn ↦ hn ⟨label a, fun n ↦ ?_⟩), hg⟩
  exact le_trans (by norm_num) (hg n).1

private def flipBit (t : Branch) (n : ℕ) : Branch := Function.update t n (!t n)

private theorem flip_ne (t : Branch) (n : ℕ) :
    pref (flipBit t n) (n + 1) ≠ pref t (n + 1) := by
  intro h
  have he := pref_eq.mp h n (Nat.lt_succ_self n)
  simp [flipBit] at he

private def shift (x : Space) (t : Branch) (n : ℕ) :=
  x + (2 / 3 : ℝ) • (e (flipBit t n) - e t)

private theorem shift_read (x : Space) (t s : Branch) (n k : ℕ) :
    read (shift x t n) s k = read x s k +
      2 / 3 * (mass (flipBit t n) ⟨k, pref s k⟩ - mass t ⟨k, pref s k⟩) := rfl

private theorem shift_mem {x : Space} {t : Branch} (hg : Good x t) (n : ℕ) :
    shift x t n ∈ obstacle := by
  rintro ⟨u, hu⟩
  by_cases h : ∃ j ≤ n, t j ≠ u j
  · let i := Nat.find h
    obtain ⟨hi, hne⟩ : i ≤ n ∧ t i ≠ u i := Nat.find_spec h
    have hp : pref t i = pref u i := pref_eq.mpr fun j hj ↦
      Classical.byContradiction fun hn ↦ Nat.find_min h hj ⟨hj.le.trans hi, hn⟩
    have he := split_mass x hp hne
    have hu' := hu (i + 1)
    rw [shift_read] at hu'
    have hb : read x u (i + 1) ≤ 1 / 4 := by
      linarith [(hg i).2, (hg (i + 1)).1]
    have hm : mass (flipBit t n) ⟨i + 1, pref u (i + 1)⟩ ≤ 1 := by
      unfold mass; split <;> norm_num
    have hp' : 0 ≤ mass t ⟨i + 1, pref u (i + 1)⟩ := by
      unfold mass; split <;> norm_num
    linarith
  · have hp : pref t (n + 1) = pref u (n + 1) := by
      push Not at h
      exact pref_eq.mpr fun i hi ↦ h i (Nat.le_of_lt_succ hi)
    have hu' := hu (n + 1)
    rw [shift_read, show read x u (n + 1) = read x t (n + 1) by simp [read, hp]] at hu'
    simp only [mass, ← hp, ite_eq_right (flip_ne t n), ite_true] at hu'
    linarith [(hg (n + 1)).2]

private theorem contAdd (E : Type) [TopologicalSpace E] [AddCommGroup E] [IsTopologicalAddGroup E] :
    ContinuousAdd E := inferInstance

local instance : ContinuousAdd Space := contAdd Space

private theorem shift_limit {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] {f : ℕ → E} {y : E}
    (x : E) (h : Tendsto f atTop (𝓝 y)) :
    Tendsto (fun n ↦ x + (2 / 3 : ℝ) • (f n - y)) atTop (𝓝 x) := by
  simpa only [sub_self, smul_zero, add_zero] using
    (tendsto_const_nhds (x := x)).add
      ((tendsto_const_nhds (x := (2 / 3 : ℝ))).smul (h.sub (tendsto_const_nhds (x := y))))

private theorem unmarked {x : Space} {t : Branch} (ht : t ∉ range label) (hg : Good x t) :
    x ∈ closure obstacle := by
  have hf : Tendsto (flipBit t) atTop (𝓝 t) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  have hh : Tendsto (shift x t) atTop (𝓝 x) :=
    shift_limit x ((e_cont ht).tendsto.comp hf)
  exact mem_closure_of_tendsto hh (Eventually.of_forall (shift_mem hg))

private theorem represent (x : Space) :
    ∃ m : ℕ, ∃ c : Fin m → ℝ, ∃ b : Fin m → Branch, ∑ i, c i • e (b i) = x := by
  classical
  obtain ⟨z, hz, he⟩ := Submodule.mem_span_set.mp x.property
  let f := Fintype.equivFin ↥z.support
  choose b hb using fun y : z.support ↦ (show ∃ t, atom t = y.val from hz y.property)
  refine ⟨_, fun i ↦ z (f.symm i).val, fun i ↦ b (f.symm i), Subtype.ext ?_⟩
  rw [Submodule.coe_sum]
  simp only [Submodule.coe_smul_of_tower, e, hb]
  exact (f.symm.sum_comp (fun y ↦ z y.val • y.val)).trans
    ((Finset.sum_finset_coe _ z.support).trans he)

private abbrev Params (m M : ℕ) := Branch × (Fin m → Icc (-(M : ℝ)) (M : ℝ)) × (Fin m → Branch)

private def eval {m M : ℕ} (p : Params m M) : Space :=
  ∑ i, (p.2.1 i).val • e (p.2.2 i)

private theorem param (t : Branch) (x : Space) :
    ∃ k : ℕ × ℕ, ∃ p : Params k.1 k.2, p.1 = t ∧ eval p = x := by
  obtain ⟨m, c, b, hc⟩ := represent x
  obtain ⟨M, hM⟩ := exists_nat_gt (∑ i, |c i|)
  have hb (i : Fin m) : c i ∈ Icc (-(M : ℝ)) (M : ℝ) :=
    abs_le.mp ((Finset.single_le_sum (fun j _ ↦ abs_nonneg (c j))
      (Finset.mem_univ i)).trans hM.le)
  exact ⟨(m, M), (t, (fun i ↦ ⟨_, hb i⟩), b), rfl, hc⟩

private theorem parameters (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    {m M : ℕ} {S : Set (Params m M)} (hs : ¬S.Countable) (hit : InjOn Prod.fst S)
    {F : Set Space} (hf : IsClosed F) (h : ∀ p ∈ S, eval p ∈ F ∧ Good (eval p) p.1) :
    (F ∩ closure obstacle).Nonempty := by
  let b (i : Fin m) (p : Params m M) := p.2.2 i
  have hb (i) : Continuous (b i) := (continuous_apply i).comp continuous_snd.snd
  obtain ⟨K, p, hp, ht, hloc⟩ :=
    generic hMA S hs Prod.fst continuous_fst hit b hb
  have he : ContinuousAt (fun q : K ↦ eval q.val) p := by
    refine tendsto_finsetSum _ (f := fun i (q : K) ↦
      (q.val.2.1 i).val • e (b i q.val)) (a := fun i ↦ (p.val.2.1 i).val • e (b i p.val))
      (fun i _ ↦ ?_)
    have hc : Continuous (fun q : K ↦ (q.val.2.1 i).val) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal.snd.fst)
    refine (hc.tendsto _).smul ?_
    by_cases ha : b i p.val ∈ range label
    · exact tendsto_const_nhds.congr' ((hloc i ha).mono fun q hq ↦ congrArg e hq.symm)
    exact (e_cont ha).tendsto.comp (((hb i).comp continuous_subtypeVal).tendsto p)
  refine ⟨eval p.val, hf.closure_subset (he.continuousWithinAt.mem_closure hp
    (fun _ hx ↦ (h _ hx).1)), unmarked ht ?_⟩
  intro n
  have hread : ContinuousAt (fun q : K ↦ read (eval q.val) q.val.1 n) p :=
    (cont_read n).continuousAt.comp (he.prodMk_nhds continuous_subtypeVal.fst.continuousAt)
  exact isClosed_Icc.closure_subset (hread.continuousWithinAt.mem_closure hp
    (fun _ hx ↦ (h _ hx).2 n))

private theorem choose_params {V : Set Space} (hv : IsCozero V) (hd : Dense (obstacle ∪ V)) :
    ∃ m M : ℕ, ∃ S : Set (Params m M), ¬S.Countable ∧ InjOn Prod.fst S ∧
      ∃ F : Set Space, IsClosed F ∧ F ⊆ V ∧ ∀ p ∈ S, eval p ∈ F ∧ Good (eval p) p.1 := by
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  obtain ⟨W, ho, he⟩ := hg.eq_iInter_nat
  have he' : V = ⋃ i, (W i)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hh (a : Index) : ∃ k : ℕ × ℕ × ℕ, ∃ p : Params k.2.1 k.2.2,
      p.1 = label a ∧ eval p ∈ (W k.1)ᶜ ∧ Good (eval p) p.1 := by
    obtain ⟨x, hx, hx'⟩ := chosen hd a
    obtain ⟨k, p, ha, he⟩ := param (label a) x
    rw [he'] at hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact ⟨(i, k), p, ha, by rwa [he], by rwa [he, ha]⟩
  let S (k : ℕ × ℕ × ℕ) := {a : Index | ∃ p : Params k.2.1 k.2.2,
      p.1 = label a ∧ eval p ∈ (W k.1)ᶜ ∧ Good (eval p) p.1}
  have hex : ∃ k, ¬(S k).Countable := by
    by_contra! h
    exact not_countable_univ (α := Index) ((countable_iUnion h).mono
      fun a _ ↦ mem_iUnion.mpr (hh a))
  obtain ⟨k, hk⟩ := hex
  choose p hp using fun a : S k ↦ a.property
  have hi : Function.Injective p := by
    intro a b he
    apply Subtype.ext
    apply label.injective
    rw [← (hp a).1, ← (hp b).1, he]
  refine ⟨k.2.1, k.2.2, range p, ?_, ?_, (W k.1)ᶜ, (ho k.1).isClosed_compl, ?_, ?_⟩
  · intro hc
    have : Countable (range p) := hc.to_subtype
    have : Countable (S k) := (hi.codRestrict (fun a ↦ mem_range_self a)).countable
    exact hk (countable_coe_iff.mp this)
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    have he : a = b := Subtype.ext (label.injective ((hp a).1.symm.trans (h.trans (hp b).1)))
    rw [he]
  · exact (subset_iUnion _ k.1).trans he'.symm.le
  · exact forall_mem_range.mpr fun a ↦ (hp a).2

/-- Under Martin's axiom at aleph one the branch space fails cozero complementation. -/
theorem not_cozero (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, hden⟩ := h.out _ cozero
  obtain ⟨_, _, _, hs, hi, _, hf, hs', h⟩ := choose_params hv hden
  obtain ⟨x, hx, hc⟩ := parameters hMA hs hi hf h
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc V hv.isOpen (hs' hx)
  exact disjoint_left.mp hd hy' hy

private theorem nocut {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] (f : Bool → E)
    (h : ∀ a b : ℝ, a • f true + b • f false = 0 → a = 0 ∧ b = 0) : ¬HasCutPoint E := by
  have hl : LinearIndependent ℝ f := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg b
    rw [Fintype.sum_bool] at hg
    cases b
    · exact (h _ _ hg).2
    · exact (h _ _ hg).1
  exact CutMore.vector (lt_of_lt_of_le (by simp) hl.cardinal_le_rank)

/-- The indicators of the two constant branches are linearly independent. -/
theorem no_cut : ¬HasCutPoint Space := by
  apply nocut (fun b ↦ e (fun _ ↦ b))
  intro a b h
  have he (d : Bool) :=
    congrArg (fun x : Space ↦ x.val.1 ⟨1, pref (fun _ ↦ d) 1⟩) h
  have he' (d : Bool) : a * mass (fun _ ↦ true) ⟨1, pref (fun _ ↦ d) 1⟩ +
      b * mass (fun _ ↦ false) ⟨1, pref (fun _ ↦ d) 1⟩ = 0 := he d
  have hn : pref (fun _ ↦ true) 1 ≠ pref (fun _ ↦ false) 1 := by
    intro he
    exact (by decide : true ≠ false) (congrFun he 0)
  exact ⟨by simpa [mass, hn.symm] using he' true, by simpa [mass, hn] using he' false⟩

end TopologyByExample.BranchVectors
