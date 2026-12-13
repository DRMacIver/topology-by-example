/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# A metrizable consonant space without a complete compatible metric

Delete one cofinal ladder per countable limit ordinal from a countable power of
the discrete first uncountable ordinal. This uses the idea of Saint Raymond's space
as described by Bouziad, Holá and Zsilinszky in *On hereditary Baireness of the
Vietoris topology* (before Theorem 4.9), here working in the full product.

Stationarity obstructs a complete compatible metric. For consonance we close a countable
initial segment under refinements by finite unions of cylinders and avoid the one deleted
ladder at the closure ordinal by the choice of the initial cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Order
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OrdinalCombinatorics
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0224

/-- The alphabet of countable ordinals, with the discrete topology. -/
structure Letter where
  /-- The ordinal underlying the letter. -/
  val : OrdinalCombinatorics.OmegaOne

/-- A short name for the ordinal index type. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

instance : TopologicalSpace Letter := ⊥
instance : DiscreteTopology Letter := ⟨rfl⟩

/-- The ambient space of sequences. -/
abbrev Ambient := ℕ → Letter

open Classical in
/-- A fixed cofinal ladder below every limit. Outside the limits use a dummy value. -/
def ladder (a : Stage) : Ambient :=
  if h : IsSuccLimit a then fun n => ⟨(Classical.choice (exists_ladder ⟨a, h⟩)).point n⟩
  else fun _ => ⟨a⟩

/-- The indices of deleted points. -/
def limits := {a : Stage | IsSuccLimit a}

/-- The points to delete. -/
def deleted := ladder '' limits

/-- Our space as a subspace of the product. -/
def space : Set Ambient := deletedᶜ

theorem below {a : Stage} (ha : a ∈ limits) (n : ℕ) : (ladder a n).val < a := by
  rw [ladder, dite_eq_left (show IsSuccLimit a from ha)]
  exact (Classical.choice (exists_ladder ⟨a, ha⟩)).below n

theorem cofinal {a : Stage} (ha : a ∈ limits) {b : Stage} (hb : b < a) :
    ∃ i, b < (ladder a i).val := by
  rw [ladder, dite_eq_left (show IsSuccLimit a from ha)]
  exact (Classical.choice (exists_ladder ⟨a, ha⟩)).cofinal b hb

theorem ladder_ne {a b : Stage} (ha : a ∈ limits) (hb : b ∈ limits) (hlt : a < b) :
    ladder b ≠ ladder a := by
  intro he
  obtain ⟨i, hi⟩ := cofinal hb hlt
  rw [he] at hi
  exact hi.not_ge (below ha i).le

theorem cylinder_nhds {x : Ambient} {U : Set Ambient} (hU : U ∈ 𝓝 x) :
    ∃ n, PiNat.cylinder x n ⊆ U := by
  obtain ⟨_, ⟨y, n, rfl⟩, hx, hy⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ => Letter).mem_nhds_iff.mp hU
  exact ⟨n, (PiNat.mem_cylinder_iff_eq.mp hx).symm ▸ hy⟩

theorem cof_ne : Order.cof Stage ≠ ℵ₀ := by
  simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

/-! ### A stationary set of ladders has a perfect subset in its closure -/

theorem fixed_prefix (n : ℕ) {S : Set Stage} (hS : IsStationary S) (hL : S ⊆ limits) :
    ∃ T ⊆ S, IsStationary T ∧
      ∀ a ∈ T, ∀ b ∈ T, ladder b ∈ PiNat.cylinder (ladder a) n := by
  induction n with
  | zero => exact ⟨S, Subset.rfl, hS, by simp⟩
  | succ n ih =>
    obtain ⟨T, hTS, hT, h⟩ := ih
    obtain ⟨c, hc⟩ := exists_isStationary_preimage_singleton cof_ne hT
      (f := fun a => (ladder a n).val)
      (fun _ ha => below (hL (hTS ha)) n)
    refine ⟨{a ∈ T | (ladder a n).val = c}, fun _ ha => hTS ha.1, hc, ?_⟩
    intro a ha b hb i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
    · exact h a ha.1 b hb.1 i hlt
    · exact congrArg Letter.mk (hb.2.trans ha.2.symm)

theorem preperfect_ladders {S : Set Stage} (hS : IsStationary S) (hL : S ⊆ limits) :
    ∃ A : Set Ambient, A.Nonempty ∧ A ⊆ ladder '' S ∧ Preperfect A := by
  let hit (a : Stage) (n : ℕ) := {b ∈ S | ladder b ∈ PiNat.cylinder (ladder a) n}
  let bad (n : ℕ) := {a ∈ S | ¬ IsStationary (hit a n)}
  have hbad : ¬ IsStationary (⋃ n, bad n) := by
    rw [isStationary_iUnion_iff_of_countable cof_ne]
    rintro ⟨n, hn⟩
    obtain ⟨T, ht, hT, he⟩ := fixed_prefix n hn (fun _ ha => hL ha.1)
    obtain ⟨a, ha⟩ := hT.nonempty
    exact (ht ha).2 (hT.mono fun b hb => ⟨(ht hb).1, he a ha b hb⟩)
  obtain ⟨C, hC, hd⟩ := not_isStationary_iff.mp hbad
  have hmeet : IsStationary (S ∩ C) := by
    intro D hD
    obtain ⟨a, ha, hc, hd⟩ := hS (hC.inter cof_ne hD)
    exact ⟨a, ⟨ha, hc⟩, hd⟩
  refine ⟨ladder '' (S ∩ C), hmeet.nonempty.image _, image_mono inter_subset_left,
    preperfect_iff_nhds.mpr ?_⟩
  rintro _ ⟨a, ha, rfl⟩ U hU
  obtain ⟨n, hn⟩ := cylinder_nhds hU
  have hs : IsStationary (hit a n) := by
    by_contra h
    exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, ha.1, h⟩) ha.2
  obtain ⟨b, hb, hbc, hab⟩ := hs (hC.inter_Ioi a)
  exact ⟨ladder b, ⟨hn hb.2, b, ⟨hb.1, hbc⟩, rfl⟩, ladder_ne (hL ha.1) (hL hb.1) hab⟩

/-- A compact set uses only countably many letters, bounding all its ladder indices. -/
theorem countable_compact {K : Set Ambient} (hk : IsCompact K) (h : K ⊆ deleted) :
    K.Countable := by
  let A (i : ℕ) := (fun x : Ambient => x i) '' K
  have hA (i : ℕ) : (A i).Countable :=
    (hk.image (continuous_apply i)).finite_of_discrete.countable
  obtain ⟨b, hb⟩ := exists_bound_of_countable ((countable_iUnion hA).image Letter.val)
  obtain ⟨c, hbc⟩ := exists_gt b
  apply ((to_countable (Iio c)).image ladder).mono
  intro x hx
  obtain ⟨a, ha, rfl⟩ := h hx
  refine ⟨a, lt_of_le_of_lt (le_of_not_gt ?_) hbc, rfl⟩
  intro hba
  obtain ⟨i, hi⟩ := cofinal ha hba
  have hlt : (ladder a i).val < b :=
    hb ⟨_, mem_iUnion.mpr ⟨i, ladder a, hx, rfl⟩, rfl⟩
  exact hi.not_ge hlt.le

theorem no_perfect {K : Set Ambient} (hk : Perfect K) (hne : K.Nonempty) (h : K ⊆ deleted) :
    False := by
  let := upgradeIsCompletelyMetrizable Ambient
  obtain ⟨f, hfk, hf, hinj⟩ := hk.exists_nat_bool_injection hne
  have hct := (countable_compact (isCompact_range hf) (hfk.trans h)).preimage hinj
  rw [preimage_range, countable_univ_iff] at hct
  obtain ⟨g, hg⟩ := countable_iff_exists_surjective.mp hct
  obtain ⟨n, hn⟩ := hg (fun i => !(g i i))
  exact (Bool.not_eq_self _).mp (congrFun hn n).symm

theorem not_completely_metrizable : ¬ IsCompletelyMetrizableSpace space := by
  intro hc
  obtain ⟨U, hu, h⟩ := (isGδ_of_isCompletelyMetrizableSpace (A := space)).eq_iInter_nat
  let S (n : ℕ) := {a ∈ limits | ladder a ∉ U n}
  have hcover : limits ⊆ ⋃ n, S n := by
    intro a ha
    have hn : ladder a ∉ space := fun h => h ⟨a, ha, rfl⟩
    rw [h, mem_iInter] at hn
    obtain ⟨n, hn⟩ := not_forall.mp hn
    exact mem_iUnion.mpr ⟨n, ha, hn⟩
  have hs := (isClub_limitStages.isStationary cof_ne).mono hcover
  obtain ⟨n, hn⟩ := (isStationary_iUnion_iff_of_countable cof_ne).mp hs
  obtain ⟨A, hA, hsub, hp⟩ := preperfect_ladders hn (fun _ ha => ha.1)
  apply no_perfect hp.perfect_closure hA.closure
  have hAc : A ⊆ (U n)ᶜ := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := hsub hx
    exact ha.2
  intro x hx
  by_contra hh
  have hmem : x ∈ space := hh
  rw [h] at hmem
  exact closure_minimal hAc (hu n).isClosed_compl hx (mem_iInter.mp hmem n)

/-! ### Refinement by cylinders -/

/-- Restriction of an ambient set to the surviving points. -/
def trace (A : Set Ambient) : Set space := Subtype.val ⁻¹' A

/-- The compact-family condition on unions of opens. -/
def Finitary (H : Set (Set space)) : Prop :=
  ∀ 𝒰 : Set (Set space), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
    ∃ ℱ : Finset (Set space), (↑ℱ : Set (Set space)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set space)) ∈ H

/-- One clopen refinement whose trace belongs to the given family. -/
structure Step (H : Set (Set space)) where
  /-- The ambient clopen set. -/
  carrier : Set Ambient
  /-- Clopenness will give both refinements and closed limits. -/
  clopen : IsClopen carrier
  /-- Its trace is in the prescribed family. -/
  good : trace carrier ∈ H

/-- Only finitely many values are used at each of the first `m` coordinates. -/
def Narrow (m : ℕ) (V : Set Ambient) : Prop :=
  ∀ i < m, ((fun x : Ambient => x i) '' V).Finite

theorem cylinder_properties (x : Ambient) (m : ℕ) :
    IsClopen (PiNat.cylinder x m) ∧ Narrow m (PiNat.cylinder x m) := by
  refine ⟨⟨?_, PiNat.isOpen_cylinder _ _ _⟩, ?_⟩
  · rw [PiNat.cylinder_eq_pi]
    exact isClosed_set_pi fun _ _ => isClosed_singleton
  · intro i hi
    apply (finite_singleton (x i)).subset
    rintro _ ⟨y, hy, rfl⟩
    exact hy i hi

variable {H : Set (Set space)}

theorem refine_open (hH : Finitary H) (W : Set Ambient) (ho : IsOpen W) (hw : trace W ∈ H)
    (m : ℕ) : ∃ s : Step H, s.carrier ⊆ W ∧ Narrow m s.carrier := by
  let good (V : Set Ambient) := IsClopen V ∧ V ⊆ W ∧ Narrow m V
  let 𝒰 := {U : Set space | ∃ V, good V ∧ trace V = U}
  have hcov : ⋃₀ 𝒰 = trace W := by
    apply Subset.antisymm
    · apply sUnion_subset
      rintro _ ⟨V, hg, rfl⟩
      exact preimage_mono hg.2.1
    · intro x hx
      obtain ⟨k, hk⟩ := cylinder_nhds (ho.mem_nhds (show x.val ∈ W from hx))
      let V := PiNat.cylinder x.val (max k m)
      obtain ⟨hc, hn⟩ := cylinder_properties x.val (max k m)
      have hg : good V := ⟨hc, (PiNat.cylinder_anti _ (le_max_left k m)).trans hk,
        fun i hi => hn i (hi.trans_le (le_max_right _ _))⟩
      exact mem_sUnion.mpr ⟨trace V, ⟨V, hg, rfl⟩, PiNat.self_mem_cylinder _ _⟩
  have hopen : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ ⟨V, hg, rfl⟩
    exact hg.1.2.preimage continuous_subtypeVal
  obtain ⟨F, hf, hF⟩ := hH 𝒰 hopen (hcov.symm ▸ hw)
  have rep (i : F) : ∃ V, good V ∧ trace V = i.val := hf i.property
  choose V hv he using rep
  have hfinite : (range V).Finite := finite_range V
  have hg : ∀ A ∈ range V, good A := by
    rintro _ ⟨i, rfl⟩
    exact hv i
  let A := ⋃₀ range V
  have hcl : IsClopen A := by
    refine ⟨?_, isOpen_sUnion fun U hu => (hg U hu).1.2⟩
    rw [show A = ⋃₀ range V from rfl, sUnion_eq_biUnion]
    exact hfinite.isClosed_biUnion fun U hu => (hg U hu).1.1
  have htrace : trace A = ⋃₀ ↑F := by
    ext x
    constructor
    · intro hx
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_sUnion.mp (show x.val ∈ A from hx)
      exact mem_sUnion.mpr ⟨i.val, i.property, he i ▸ (show x ∈ trace (V i) from hi)⟩
    · intro hx
      obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
      let i : F := ⟨U, hu⟩
      have hi : x ∈ trace (V i) := by rw [he]; exact hxu
      exact mem_sUnion.mpr ⟨V i, mem_range_self _, hi⟩
  refine ⟨⟨A, hcl, htrace.symm ▸ hF⟩, sUnion_subset (fun U hu => (hg U hu).2.1), ?_⟩
  intro i hi
  change ((fun x : Ambient => x i) '' A).Finite
  rw [show A = ⋃₀ range V from rfl, sUnion_eq_biUnion, image_iUnion₂]
  exact hfinite.biUnion fun U hu => (hg U hu).2.2 i hi

theorem refine_step (hH : Finitary H) (m : ℕ) (a : Stage) (s : Step H) :
    ∃ t : Step H, t.carrier ⊆ s.carrier ∧ Narrow m t.carrier ∧
      (a ∈ limits → ladder a ∉ t.carrier) := by
  by_cases ha : a ∈ limits
  · let V := s.carrier \ {ladder a}
    have ht : trace V = trace s.carrier := by
      apply Subset.antisymm (preimage_mono sdiff_subset)
      intro x hx
      refine ⟨hx, ?_⟩
      intro he
      exact x.property ⟨a, ha, (show x.val = ladder a from he).symm⟩
    obtain ⟨t, hsub, hn⟩ := refine_open hH V (s.clopen.2.sdiff isClosed_singleton)
      (ht.symm ▸ s.good) m
    exact ⟨t, hsub.trans sdiff_subset, hn, fun _ h => (hsub h).2 rfl⟩
  · obtain ⟨t, hsub, hn⟩ := refine_open hH s.carrier s.clopen.2 s.good m
    exact ⟨t, hsub, hn, fun h => (ha h).elim⟩

/-! ### Keeping all histories below one ordinal -/

/-- Given bounds for the outputs of all finite refinement histories, find a countable
limit closed under these bounds. The bounds for the empty histories share a strict
upper bound below that limit. -/
theorem close_histories (f : ℕ → List Stage → Stage) :
    ∃ b δ : Stage, b < δ ∧ δ ∈ limits ∧ (∀ k, f k [] < b) ∧
      ∀ k l, (∃ c < δ, ∀ a ∈ l, a < c) → f k l < δ := by
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range fun k => f k [])
  have hex (c : Stage) :
      ∃ d : Stage, ∀ k (l : List (Iio c)), f k (l.map Subtype.val) < d := by
    let g (z : ℕ × List (Iio c)) := f z.1 (z.2.map Subtype.val)
    obtain ⟨d, hd⟩ := exists_bound_of_countable (countable_range g)
    exact ⟨d, fun k l => hd (mem_range_self (k, l))⟩
  choose d hd using hex
  have hc : IsClub {δ : Stage | ∀ c < δ, d c < δ} :=
    IsClub.diag cof_ne (fun c => isClub_Ioi (d c))
  obtain ⟨δ, ⟨hδ, hcl⟩, hbδ⟩ := ((isClub_limitStages.inter cof_ne hc).inter_Ioi b).nonempty
  refine ⟨b, δ, hbδ, hδ, fun k => hb (mem_range_self k), ?_⟩
  rintro k l ⟨c, hcδ, hl⟩
  let v : List (Iio c) := l.attachWith (· < c) hl
  have he : v.map Subtype.val = l := List.attachWith_map_subtype_val hl
  exact he ▸ (hd c k v).trans (hcl c hcδ)

/-- The history of the first `n` exclusions, latest first. -/
def history (e : ℕ → Stage) : ℕ → List Stage
  | 0 => []
  | n + 1 => e n :: history e n

theorem history_length (e : ℕ → Stage) (n : ℕ) : (history e n).length = n := by
  induction n <;> simp [history, *]

theorem history_bounded {δ b : Stage} (hδ : IsSuccLimit δ) (hb : b < δ)
    {e : ℕ → Stage} (he : ∀ n, e n < δ) (n : ℕ) :
    ∃ c < δ, ∀ a ∈ history e n, a < c := by
  induction n with
  | zero => exact ⟨b, hb, by simp [history]⟩
  | succ n ih =>
    obtain ⟨c, hc, hl⟩ := ih
    obtain ⟨d, hd, hdδ⟩ := hδ.lt_iff_nonempty_Ioo.mp (max_lt hc (he n))
    refine ⟨d, hdδ, ?_⟩
    intro a ha
    rcases List.mem_cons.mp ha with rfl | h
    · exact (le_max_right _ _).trans_lt hd
    · exact (hl a h).trans ((le_max_left _ _).trans_lt hd)

/-- A tree of successive refinements. Its first argument chooses the initial depth.
Each further argument specifies the ladder to be avoided at the next step. -/
def tree (start : ℕ → Step H) (refineAt : ℕ → Stage → Step H → Step H)
    (k : ℕ) : List Stage → Step H
  | [] => start k
  | a :: l => refineAt (l.length + 1) a (tree start refineAt k l)

/-- Which coordinate is bounded at a node of the tree. -/
def coord (k : ℕ) : List Stage → ℕ
  | [] => k
  | _ :: l => l.length

/-- A nested sequence of good clopen sets whose intersection misses every ladder. -/
theorem nested_steps (hH : Finitary H) (W : Set Ambient) (ho : IsOpen W) (hw : trace W ∈ H) :
    ∃ s : ℕ → Step H, (s 0).carrier ⊆ W ∧ Antitone (fun n => (s n).carrier) ∧
      (∀ n, Narrow (n + 1) (s (n + 1)).carrier) ∧ (⋂ n, (s n).carrier) ⊆ space := by
  choose start hstart hns using fun k : ℕ => refine_open hH W ho hw (k + 1)
  choose r hr hnr hav using refine_step hH
  let T := tree start r
  have hF (k : ℕ) (l : List Stage) :
      ((fun x : Ambient => x (coord k l)) '' (T k l).carrier).Finite := by
    cases l with
    | nil => exact hns k k (Nat.lt_succ_self k)
    | cons a l =>
      exact hnr (l.length + 1) a (T k l) l.length (Nat.lt_succ_self l.length)
  have hex (k : ℕ) (l : List Stage) :
      ∃ d : Stage, ∀ x ∈ (T k l).carrier, (x (coord k l)).val < d := by
    obtain ⟨d, hd⟩ := exists_bound_of_countable ((hF k l).countable.image Letter.val)
    exact ⟨d, fun x hx => hd ⟨_, ⟨x, hx, rfl⟩, rfl⟩⟩
  choose f hf using hex
  obtain ⟨b, δ, hb, hδ, h0, hc⟩ := close_histories f
  obtain ⟨k, hk⟩ := cofinal hδ hb
  obtain ⟨u, hu⟩ := (to_countable (Iio δ)).exists_surjective ⟨b, hb⟩
  let e (n : ℕ) := (u n).val
  let s (n : ℕ) := T k (history e n)
  refine ⟨s, hstart k, antitone_nat_of_succ_le ?_, ?_, ?_⟩
  · exact fun n => hr _ (e n) (s n)
  · intro n
    have hh := hnr ((history e n).length + 1) (e n) (s n)
    exact fun i hi => hh i (by rwa [history_length])
  · intro x hx
    have hxs := mem_iInter.mp hx
    rintro ⟨a, ha, rfl⟩
    rcases lt_trichotomy a δ with hlt | rfl | hgt
    · obtain ⟨n, hn⟩ := hu ⟨a, hlt⟩
      have he : e n = a := congrArg Subtype.val hn
      have he' : e n ∈ limits := he.symm ▸ ha
      have havoid : ladder (e n) ∉ (s (n + 1)).carrier :=
        hav _ (e n) (s n) he'
      rw [he] at havoid
      exact havoid (hxs _)
    · have hsmall : (ladder a k).val < b := (hf k [] _ (hxs 0)).trans (h0 k)
      exact hk.not_ge hsmall.le
    · obtain ⟨i, hi⟩ := cofinal ha hgt
      have he : ∀ n, e n < δ := fun n => (u n).property
      have hbnd := hc k _ (history_bounded hδ hb he (i + 1))
      have hsmall := (hf k (history e (i + 1)) _ (hxs (i + 1))).trans hbnd
      have heq : coord k (history e (i + 1)) = i := history_length e i
      rw [heq] at hsmall
      exact hi.not_ge hsmall.le

/-! ### From the nested sets to a compact generator -/

theorem compact_inter {s : ℕ → Step H}
    (hn : ∀ n, Narrow (n + 1) (s (n + 1)).carrier) :
    IsCompact (⋂ n, (s n).carrier) := by
  let R (i : ℕ) := (fun x : Ambient => x i) '' (s (i + 1)).carrier
  have hR (i : ℕ) : (R i).Finite := hn i i (Nat.lt_succ_self i)
  have hcompact := isCompact_pi_infinite (fun i => (hR i).isCompact)
  refine hcompact.of_isClosed_subset (isClosed_iInter fun i => (s i).clopen.1) ?_
  intro x hx i
  exact ⟨x, mem_iInter.mp hx (i + 1), rfl⟩

/-- Every ambient open neighborhood of the intersection contains a whole step.
A sequence of counterexamples is contained in a product of finite sets, since
only finitely many initial terms can violate each finite coordinate restriction. -/
theorem captures_open {s : ℕ → Step H} (ha : Antitone (fun n => (s n).carrier))
    (hn : ∀ n, Narrow (n + 1) (s (n + 1)).carrier) {V : Set Ambient} (ho : IsOpen V)
    (hv : (⋂ n, (s n).carrier) ⊆ V) : ∃ n, (s n).carrier ⊆ V := by
  by_contra h
  have hex (n : ℕ) : ∃ x ∈ (s n).carrier, x ∉ V := not_subset.mp fun hh => h ⟨n, hh⟩
  choose x hx hne using hex
  let R (i : ℕ) := (fun y : Ambient => y i) '' (s (i + 1)).carrier ∪
    (fun n => x n i) '' Iic i
  have hR (i : ℕ) : (R i).Finite :=
    (hn i i (Nat.lt_succ_self i)).union ((finite_Iic i).image _)
  have hseq (n : ℕ) : ∀ i, x n i ∈ R i := by
    intro i
    rcases le_or_gt n i with hni | hin
    · exact Or.inr ⟨n, hni, rfl⟩
    · exact Or.inl ⟨x n, ha hin (hx n), rfl⟩
  have hc := isCompact_pi_infinite (fun i => (hR i).isCompact)
  obtain ⟨a, -, φ, hm, ht⟩ := hc.isSeqCompact (x := x) hseq
  have hout : a ∈ Vᶜ :=
    ho.isClosed_compl.mem_of_tendsto ht (Eventually.of_forall fun n => hne (φ n))
  apply hout
  apply hv
  refine mem_iInter.mpr fun n => (s n).clopen.1.mem_of_tendsto ht ?_
  filter_upwards [eventually_ge_atTop n] with m hnm
  exact ha (hnm.trans (hm.id_le m)) (hx (φ m))

theorem compact_generator (hH : Finitary H)
    (hup : ∀ U ∈ H, ∀ V : Set space, IsOpen V → U ⊆ V → V ∈ H)
    {U : Set space} (ho : IsOpen U) (hu : U ∈ H) :
    ∃ K : Set space, IsCompact K ∧ K ⊆ U ∧
      ∀ V : Set space, IsOpen V → K ⊆ V → V ∈ H := by
  obtain ⟨W, hw, hwU⟩ := isOpen_induced_iff.mp ho
  obtain ⟨s, hs, ha, hn, hK⟩ := nested_steps hH W hw (by rwa [trace, hwU])
  let K := ⋂ n, (s n).carrier
  refine ⟨trace K, ?_, ?_, ?_⟩
  · rw [IsInducing.subtypeVal.isCompact_iff]
    have him : K ⊆ range (Subtype.val : space → Ambient) := by
      rw [Subtype.range_coe]
      exact hK
    rw [trace, image_preimage_eq_of_subset him]
    exact compact_inter hn
  · rw [← hwU]
    exact preimage_mono ((iInter_subset _ 0).trans hs)
  · intro V hV hsub
    obtain ⟨Z, hz, hZ⟩ := isOpen_induced_iff.mp hV
    have hkz : K ⊆ Z := by
      intro x hx
      have hm := hsub (show (⟨x, hK hx⟩ : space) ∈ trace K from hx)
      rw [← hZ] at hm
      exact hm
    obtain ⟨n, hns⟩ := captures_open ha hn hz hkz
    apply hup _ (s n).good V hV
    rw [← hZ]
    exact preimage_mono hns

/-- A ZFC witness to Georgiou, Iliadis and Mynard's Problem 11. -/
theorem solution : CpTheoryAndFunctionSpaces.MetrizableConsonantNotCompletelyMetrizableZFC := by
  refine ⟨space, inferInstance, inferInstance, inferInstance, not_completely_metrizable, ?_⟩
  intro H hopen hup hfin U hu
  exact compact_generator hfin hup (hopen U hu) hu

end TopologyByExample.OpenProblems.Solutions.TbeOp0224
