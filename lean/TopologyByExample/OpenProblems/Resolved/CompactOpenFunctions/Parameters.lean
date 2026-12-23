/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Tactic.Choose
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UniformSpace.Closeds

/-!
# A sequential model for open tests parametrised by Baire space

The direct limit of finite powers of the convergent sequence stores finite prefixes.
The hyperspace of nonempty compact sets provides the compact tests.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3.SequentialBoxModel

open Set Filter Topology

/-- Sequences of extended natural numbers. -/
abbrev Cube := ℕ → ℕ∞

/-- A sequence of extended naturals which is eventually infinite. -/
structure Code where
  /-- The underlying sequence of a code. -/
  out : Cube
  finite : ∃ n : ℕ, ∀ i, n ≤ i → out i = ⊤

@[ext] theorem Code.ext_fun {x y : Code} (h : ∀ i, x.out i = y.out i) : x = y := by
  cases x
  cases y
  congr
  exact funext h

/-- Keep an initial segment and fill the remaining coordinates with infinity. -/
def stage (n : ℕ) (q : Cube) : Code :=
  ⟨fun i => if i < n then q i else ⊤, n, fun _ hi => ite_eq_right (not_lt.mpr hi)⟩

/-- The constant code with value infinity. -/
def origin : Code := ⟨fun _ => ⊤, 0, fun _ _ => rfl⟩

instance : TopologicalSpace Code where
  IsOpen O := ∀ n, IsOpen (stage n ⁻¹' O)
  isOpen_univ := fun _ => isOpen_univ
  isOpen_inter := fun U V hu hv n => (hu n).inter (hv n)
  isOpen_sUnion := by
    intro S hs n
    rw [preimage_sUnion]
    exact isOpen_biUnion fun u hu => hs u hu n

theorem stage_continuous (n : ℕ) : Continuous (stage n) :=
  ⟨fun _ h => h n⟩

instance sequential : SequentialSpace Code where
  isClosed_of_seq := by
    intro A h
    apply isOpen_compl_iff.mp
    intro n
    exact ((h.preimage (stage_continuous n).seqContinuous).isClosed).isOpen_compl

/-- Codes satisfying prescribed coordinatewise lower bounds. -/
def box (b : ℕ → ℕ) : Set Code := {z | ∀ i, (b i : ℕ∞) ≤ z.out i}

theorem origin_mem (b : ℕ → ℕ) : origin ∈ box b := fun _ => le_top

private theorem open_tail (k : ℕ) : IsOpen (Ici (k : ℕ∞)) := by
  cases k with
  | zero => simp
  | succ k =>
    have eq : Ici ((k+1 : ℕ) : ℕ∞) = Ioi (k : ℕ∞) := by
      ext a
      cases a using ENat.recTopCoe with
      | top => simp
      | coe j => exact
          (ENat.natCast_le_natCast.trans (Nat.succ_le_iff)).trans ENat.natCast_lt_natCast.symm
    rw [eq]
    exact isOpen_Ioi

theorem box_open (b : ℕ → ℕ) : IsOpen (box b) := by
  intro n
  have eq : stage n ⁻¹' box b =
      ⋂ i : Fin n, (fun q : Cube => q i.val) ⁻¹' Ici (b i.val : ℕ∞) := by
    ext q
    simp only [mem_preimage, mem_iInter, mem_Ici]
    constructor
    · intro h i
      simpa [stage, i.isLt] using h i.val
    · intro h i
      by_cases hi : i < n
      · simpa [stage, hi] using h ⟨i, hi⟩
      · simp [stage, hi]
  rw [eq]
  exact isOpen_iInter_of_finite fun i => (open_tail _).preimage (continuous_apply i.val)

private theorem lower_tail {V : Set ℕ∞} (vo : IsOpen V) (vt : ⊤ ∈ V) :
    ∃ k : ℕ, Ici (k : ℕ∞) ⊆ V := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (ENat.tendsto_natCast_nhds_top (vo.mem_nhds vt))
  refine ⟨k, ?_⟩
  intro a ha
  cases a using ENat.recTopCoe with
  | top => exact vt
  | coe j => exact hk j (ENat.natCast_le_natCast.mp ha)

/-- All codes truncated at this stage and meeting the prefix bounds belong to the set. -/
def prefixGood (O : Set Code) (n : ℕ) (b : ℕ → ℕ) : Prop :=
  ∀ q : Cube, (∀ i < n, (b i : ℕ∞) ≤ q i) → stage n q ∈ O

private theorem extend_good {O : Set Code} (ho : IsOpen O) (n : ℕ) (b : ℕ → ℕ)
    (good : prefixGood O n b) :
    ∃ k, prefixGood O (n + 1) (Function.update b n k) := by
  let A : Set Cube := ⋂ i : Fin n, (fun q : Cube => q i.val) ⁻¹' Ici (b i.val : ℕ∞)
  have ca : IsCompact A := (isClosed_iInter fun i : Fin n =>
    isClosed_Ici.preimage (continuous_apply i.val)).isCompact
  let ins : Cube × ℕ∞ → Cube := fun p => Function.update p.1 n p.2
  have ci : Continuous ins := by
    apply continuous_pi
    intro i
    by_cases h : i = n
    · subst i
      simpa [ins] using (continuous_snd : Continuous (fun p : Cube × ℕ∞ => p.2))
    · simpa [ins, Function.update_of_ne h, Function.comp_def] using
        ((continuous_apply i).comp (continuous_fst : Continuous (fun p : Cube × ℕ∞ => p.1)))
  have fits : A ×ˢ ({⊤} : Set ℕ∞) ⊆ ins ⁻¹' (stage (n + 1) ⁻¹' O) := by
    rintro ⟨q, t⟩ ⟨hq, ht⟩
    have et : t = ⊤ := ht
    subst t
    have same : stage (n + 1) (ins (q, ⊤)) = stage n q := by
      ext i
      by_cases il : i < n
      · change (if i < n + 1 then ins (q, ⊤) i else ⊤) = (if i < n then q i else ⊤)
        rw [ite_eq_left (Nat.lt_succ_of_lt il), ite_eq_left il]
        exact Function.update_of_ne il.ne _ _
      · by_cases ie : i = n
        · subst i
          simp [stage, ins]
        · have ih : ¬i < n + 1 := by omega
          change (if i < n + 1 then ins (q, ⊤) i else ⊤) = (if i < n then q i else ⊤)
          rw [ite_eq_right ih, ite_eq_right il]
    change stage (n + 1) (ins (q, ⊤)) ∈ O
    rw [same]
    exact good q fun i hi => mem_iInter.mp hq ⟨i, hi⟩
  obtain ⟨U, V, _, vo, au, tv, uv⟩ := generalized_tube_lemma ca isCompact_singleton
    ((ho (n + 1)).preimage ci) fits
  obtain ⟨k, hk⟩ := lower_tail vo (tv (mem_singleton _))
  refine ⟨k, fun q hq => ?_⟩
  have qa : q ∈ A := mem_iInter.mpr fun i => by
    simpa [Function.update_of_ne i.isLt.ne] using hq i.val (Nat.lt_succ_of_lt i.isLt)
  have qn : (k : ℕ∞) ≤ q n := by simpa using hq n (Nat.lt_succ_self n)
  have z := uv (show (q, q n) ∈ U ×ˢ V from ⟨au qa, hk qn⟩)
  simpa [ins] using z

theorem open_contains_box {O : Set Code} (ho : IsOpen O) (hz : origin ∈ O) :
    ∃ b, box b ⊆ O := by
  classical
  have start : prefixGood O 0 (fun _ => 0) := by
    intro q _
    have zero : stage 0 q = origin := by ext i; simp [stage, origin]
    exact zero ▸ hz
  let states : (n : ℕ) → {b : ℕ → ℕ // prefixGood O n b} :=
    Nat.rec ⟨_, start⟩ (fun n prev =>
      ⟨Function.update prev.val n (extend_good ho n prev.val prev.property).choose,
       (extend_good ho n prev.val prev.property).choose_spec⟩)
  let b (i : ℕ) := (states (i+1)).val i
  have agree (j i : ℕ) (hi : i < j) : (states j).val i = b i := by
    induction j with
    | zero => omega
    | succ j ih =>
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hi) with il | rfl
      · change Function.update (states j).val j _ i = b i
        rw [Function.update_of_ne il.ne]
        exact ih il
      · rfl
  refine ⟨b, ?_⟩
  intro z hz'
  obtain ⟨n, tail⟩ := z.finite
  have ok := (states n).property z.out (fun i hi => by rw [agree n i hi]; exact hz' i)
  have same : stage n z.out = z := by
    ext i
    by_cases h : i < n
    · simp [stage, h]
    · simp [stage, h, tail i (not_lt.mp h)]
  exact same ▸ ok

theorem origin_closure_iff {A : Set Code} :
    origin ∈ closure A ↔ ∀ b : ℕ → ℕ, ∃ z ∈ A, z ∈ box b := by
  rw [mem_closure_iff]
  constructor
  · intro h b
    obtain ⟨z, hb, ha⟩ := h (box b) (box_open b) (origin_mem b)
    exact ⟨z, ha, hb⟩
  · intro h O ho hz
    obtain ⟨b, hb⟩ := open_contains_box ho hz
    obtain ⟨z, za, zb⟩ := h b
    exact ⟨z, hb zb, za⟩

end M1M3.SequentialBoxModel

namespace M1M3.OpenParameterTrace

open Set Filter Topology M1M3.SequentialBoxModel

/-- Baire space, ordered coordinatewise. -/
abbrev Param := ℕ → ℕ

theorem cylinder_in_open {O : Set Param} (ho : IsOpen O) {a : Param} (ha : a ∈ O) :
    ∃ n, PiNat.cylinder a n ⊆ O := by
  obtain ⟨_, ⟨v, n, rfl⟩, hav, hv⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => ℕ)).exists_subset_of_mem_open ha ho
  exact ⟨n, (PiNat.mem_cylinder_iff_eq.mp hav).symm ▸ hv⟩

variable {X : Type*}

/-- Every parameter below the specified prefix bound selects a set containing the point. -/
def Safe (U : Param → Set X) (y : X) (a : Param) (n : ℕ) : Prop :=
  ∀ b : Param, (∀ i < n, b i ≤ a i) → y ∈ U b

theorem finite_safe {U : Param → Set X} (anti : Antitone U)
    (sections : ∀ y, IsOpen {a | y ∈ U a}) {y : X} {a : Param} (hy : y ∈ U a) :
    ∃ n, Safe U y a n := by
  obtain ⟨n, hn⟩ := cylinder_in_open (sections y) hy
  refine ⟨n, fun b hb => ?_⟩
  let c : Param := fun i => if i < n then a i else b i
  have hc : c ∈ PiNat.cylinder a n := PiNat.mem_cylinder_iff.mpr
    (fun i hi => ite_eq_left hi)
  have hb' : b ≤ c := by
    intro i
    by_cases h : i < n
    · simpa [c, h] using hb i h
    · simp [c, h]
  exact anti hb' (hn hc)

/-- Encode a finite prefix of a parameter. -/
def prefixCode (a : Param) (n : ℕ) : Code := stage n (fun i => (a i : ℕ∞))

theorem prefix_mem_box {a b : Param} {n : ℕ} :
    prefixCode a n ∈ box b ↔ ∀ i < n, b i ≤ a i := by
  constructor
  · intro hb i hi
    have h := hb i
    change (b i : ℕ∞) ≤ (if i < n then (a i : ℕ∞) else ⊤) at h
    rw [ite_eq_left hi] at h
    exact ENat.natCast_le_natCast.mp h
  · intro h i
    change (b i : ℕ∞) ≤ (if i < n then (a i : ℕ∞) else ⊤)
    split_ifs with hi
    · exact ENat.natCast_le_natCast.mpr (h i hi)
    · exact le_top

/-- Pair each point with all codes witnessing its safety. -/
def labels (U : Param → Set X) (A : Set X) : Set (Code × X) :=
  {p | p.2 ∈ A ∧ ∃ a n, p.1 = prefixCode a n ∧ Safe U p.2 a n}

theorem origin_in_label_closure {U : Param → Set X} {A : Set X} (anti : Antitone U)
    (sections : ∀ y, IsOpen {a | y ∈ U a}) (hit : ∀ a, (A ∩ U a).Nonempty) :
    origin ∈ closure (Prod.fst '' labels U A) := by
  apply origin_closure_iff.mpr
  intro b
  obtain ⟨y, ya, yb⟩ := hit b
  obtain ⟨n, hn⟩ := finite_safe anti sections yb
  have member : (prefixCode b n, y) ∈ labels U A := ⟨ya, b, n, rfl, hn⟩
  exact ⟨prefixCode b n, ⟨_, member, rfl⟩, prefix_mem_box.mpr (fun _ _ => le_rfl)⟩

theorem box_forces_label {U : Param → Set X} {A : Set X} {z : Code} {y : X}
    (label : (z, y) ∈ labels U A) {b : Param} (hz : z ∈ box b) : y ∈ A ∩ U b := by
  obtain ⟨ya, a, n, rz, hn⟩ := label
  change z = prefixCode a n at rz
  rw [rz] at hz
  exact ⟨ya, hn b (prefix_mem_box.mp hz)⟩

/-- The compact set of parameters bounded above by a given parameter. -/
def principalBox (h : Param) : Set Param := {t | ∀ i, t i ≤ h i}

theorem compact_principalBox (h : Param) : IsCompact (principalBox h) := by
  exact isCompact_pi_infinite fun i => (finite_Iic (h i)).isCompact

theorem all_compacts_bounded {K : Set Param} (hk : IsCompact K) :
    ∃ h, K ⊆ principalBox h := by
  classical
  have coord (i : ℕ) : ((fun t : Param => t i) '' K).Finite :=
    (hk.image (continuous_apply i)).finite_of_discrete
  choose h hh using fun i => (coord i).bddAbove
  exact ⟨h, fun t ht i => hh i ⟨t, ht, rfl⟩⟩

theorem bounded_prefix_in_open {V : Set Param} (vo : IsOpen V) {h : Param}
    (vh : principalBox h ⊆ V) : ∃ n, ∀ t : Param, (∀ i < n, t i ≤ h i) → t ∈ V := by
  classical
  let K := principalBox h
  choose n hn using fun x : K => cylinder_in_open vo (vh x.property)
  obtain ⟨F, hF⟩ := (compact_principalBox h).elim_nhds_subcover'
    (fun x hx => PiNat.cylinder x (n ⟨x, hx⟩))
    (fun x hx => (PiNat.isOpen_cylinder (fun _ => ℕ) x _).mem_nhds
      (PiNat.self_mem_cylinder x (n ⟨x, hx⟩)))
  let N := F.sup n
  refine ⟨N, fun t ht => ?_⟩
  let u : Param := fun i => if i < N then t i else 0
  have hu : u ∈ K := by
    intro i
    by_cases hi : i < N
    · simpa [u, hi] using ht i hi
    · simp [u, hi]
  obtain ⟨v, hv, huf⟩ := mem_iUnion₂.mp (hF hu)
  apply hn v
  apply PiNat.mem_cylinder_iff.mpr
  intro i hi
  have hiN : i < N := hi.trans_le (Finset.le_sup hv)
  simpa [u, hiN] using PiNat.mem_cylinder_iff.mp huf i hi

theorem open_sections_of_compact_test {V : Set Param} (vo : IsOpen V) :
    IsOpen {h | principalBox h ⊆ V} := by
  apply (PiNat.isTopologicalBasis_cylinders (fun _ => ℕ)).isOpen_iff.mpr
  intro h hh
  obtain ⟨n, hn⟩ := bounded_prefix_in_open vo hh
  refine ⟨PiNat.cylinder h n, ⟨h, n, rfl⟩, PiNat.self_mem_cylinder h n, ?_⟩
  intro b hb t ht
  exact hn t fun i hi => (ht i).trans_eq (PiNat.mem_cylinder_iff.mp hb i hi)

end M1M3.OpenParameterTrace

namespace M1M3.PolishCompactResolution

open Set Topology TopologicalSpace M1M3.OpenParameterTrace

variable {Y : Type*} [TopologicalSpace Y]

/-- A monotone upper semicontinuous family cofinal among compact subsets. -/
structure Resolution (Y : Type*) [TopologicalSpace Y] where
  /-- The compact test set at each parameter. -/
  K : Param → Set Y
  compact : ∀ h, IsCompact (K h)
  monotone : Monotone K
  cofinal : ∀ C : Set Y, IsCompact C → ∃ h, C ⊆ K h
  upper : ∀ V : Set Y, IsOpen V → IsOpen {h | K h ⊆ V}

/-- Take the union of the compacta parametrized by each principal box. -/
noncomputable def ofHyperspaceMap (q : Param → NonemptyCompacts Y) (cq : Continuous q)
    (sq : Function.Surjective q) : Resolution Y where
  K h := ⋃ L ∈ q '' principalBox h, (L : Set Y)
  compact h := NonemptyCompacts.isCompact_biUnion_coe_of_isCompact
    ((compact_principalBox h).image cq)
  monotone := by
    intro a b hab
    apply biUnion_mono
    · exact image_mono (fun _ ht i => (ht i).trans (hab i))
    · intro _ _
      exact Subset.rfl
  cofinal C hc := by
    rcases C.eq_empty_or_nonempty with rfl | hn
    · exact ⟨fun _ => 0, empty_subset _⟩
    · obtain ⟨t, ht⟩ := sq ⟨⟨C, hc⟩, hn⟩
      refine ⟨t, ?_⟩
      intro y hy
      apply mem_iUnion₂.mpr
      exact ⟨⟨⟨C, hc⟩, hn⟩, ⟨t, (fun _ => le_rfl), ht⟩, hy⟩
  upper V vo := by
    let O := q ⁻¹' {L : NonemptyCompacts Y | (L : Set Y) ⊆ V}
    have ho : IsOpen O := (NonemptyCompacts.isOpen_subsets_of_isOpen vo).preimage cq
    have eq : {h | (⋃ L ∈ q '' principalBox h, (L : Set Y)) ⊆ V} =
        {h | principalBox h ⊆ O} := by
      ext h
      simp only [mem_ofPred_eq, iUnion₂_subset_iff]
      constructor
      · intro H t ht
        exact H (q t) ⟨t, ht, rfl⟩
      · rintro H L ⟨t, ht, rfl⟩
        exact H ht
    rw [eq]
    exact open_sections_of_compact_test ho

theorem exists_resolution [PolishSpace Y] [Nonempty Y] : Nonempty (Resolution Y) := by
  let := upgradeIsCompletelyMetrizable Y
  obtain ⟨q, cq, sq⟩ := exists_nat_nat_continuous_surjective_of_completeSpace (NonemptyCompacts Y)
  exact ⟨ofHyperspaceMap q cq sq⟩

end M1M3.PolishCompactResolution

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
