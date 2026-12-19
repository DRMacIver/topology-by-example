/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottHierarchy
public import TopologyByExample.Theorems.ScottCovers
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.ParacompactRelative
import all TopologyByExample.Theorems.CoverGames

/-!
# A Rothberger Scott space under diamond

Order the supports by reverse inclusion. At an omitted row every support has
bounded trace, so a compact family has bounded union. Successive tail unions
give the directed suprema forcing single selections to suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Topology TopologicalSpace

namespace TopologyByExample.ScottLadder

open OrdinalCombinatorics CoverGames

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- A support from one of the finite stages. -/
@[ext] structure Point (d : System) where
  /-- The underlying set of ordinals. -/
  val : Set I
  /-- Membership in the hierarchy. -/
  property : val ∈ ⋃ n, stage d n

/-- Choose a guessing system under diamond. -/
abbrev Space (h : Diamond) := Point (Classical.choice (exists_system h))

variable {d : System}

instance : PartialOrder (Point d) :=
  PartialOrder.lift (fun x ↦ OrderDual.toDual x.val) fun _ _ h ↦ Point.ext h

instance : TopologicalSpace (Point d) := Topology.scott _ univ
instance : Topology.IsScott (Point d) univ := ⟨rfl⟩

private theorem spec {x y : Point d} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, Topology.IsScott.closure_singleton]
  exact Iff.rfl

instance : ScottTopologySpace (Point d) where
  isOpen_iff_isScottOpenSpec U := by
    rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ),
      dirSupInaccOn_univ, IsScottOpenSpec, isSaturated_iff_forall_specLE]
    have hd (D : Set (Point d)) : DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
      simp only [DirectedOn, spec]
    have hl (D : Set (Point d)) (s : Point d) : IsSpecLUB D s ↔ IsLUB D s := by
      simp only [IsSpecLUB, spec]
      exact Iff.rfl
    simp only [hd, hl, spec]
    exact and_congr ⟨fun h _ hx _ hy ↦ h hy hx, fun h _ _ hy hx ↦ h _ hx _ hy⟩ Iff.rfl

private def zero (d : System) : Point d := ⟨∅, mem_iUnion.mpr ⟨0, empty_mem d _⟩⟩

private def atom (d : System) (i : I) : Point d := ⟨{i}, mem_iUnion.mpr ⟨0, atom_mem d i⟩⟩

instance : Nonempty (Point d) := ⟨zero d⟩
instance : Nontrivial (Point d) :=
  ⟨atom d ⊥, zero d, fun he ↦ (singleton_nonempty _).ne_empty (congrArg Point.val he)⟩

/-- The singletons give an uncountable subfamily. -/
theorem uncountable : ¬Countable (Point d) := by
  intro h
  have hi : Function.Injective (atom d) := fun _ _ he ↦
    singleton_injective (congrArg Point.val he)
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    (@Set.countable_univ I (Function.Injective.countable hi))
  exact lt_irrefl b (hb (mem_univ b))

private theorem pair_mem {x y : Set I} (hx : x ∈ ⋃ n, stage d n)
    (hy : y ∈ ⋃ n, stage d n) : x ∪ y ∈ ⋃ n, stage d n := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  exact mem_iUnion.mpr ⟨max i j, additive d _ (increase d (le_max_left i j) hi)
    (increase d (le_max_right i j) hj)⟩

/-- A relatively compact family has countable union. -/
theorem countable_union {K : Set (Point d)} (hk : WayBelowOpen K univ) :
    {i | ∃ x ∈ K, i ∈ x.val}.Countable := by
  by_contra hn
  have hlarge (b : I) : ∃ c, (∃ x ∈ K, c ∈ x.val) ∧ b < c := by
    obtain ⟨b', hb⟩ := exists_gt b
    obtain ⟨c, hc, hbc⟩ := isCofinal_of_uncountable hn b'
    exact ⟨c, hc, hb.trans_le hbc⟩
  choose f hf hg using hlarge
  obtain ⟨a, hl, ha, hcl⟩ := d.quiet f
  obtain ⟨L⟩ := exists_ladder ⟨a, hl⟩
  let C (n : ℕ) := {x : Point d | ∀ i ∈ x.val, i < a → i ≤ L.point n}
  have hs (n) : IsSaturated (C n) := by
    apply isSaturated_iff_forall_specLE.mpr
    intro x hx y hy i hi
    exact hx i ((show y.val ⊆ x.val from spec.mp hy) hi)
  have hm : Monotone C := fun _ _ h _ hx i hi hia ↦
    (hx i hi hia).trans (L.strictMono.monotone h)
  have hc (x : Point d) : ∃ n, x ∈ C n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp x.property
    obtain ⟨b, hb, h⟩ := bounded_trace d hl ha n _ hn
    obtain ⟨m, hm⟩ := L.cofinal b hb
    exact ⟨m, fun i hi hia ↦ (h i hi hia).trans hm.le⟩
  obtain ⟨n, h⟩ := ScottCovers.absorbs_relative hs hm hc hk
  obtain ⟨x, hx, hm⟩ := hf (L.point n)
  exact (hg _).not_ge (h hx _ hm (hcl _ (L.below n)))

/-- A countable union of relatively compact families misses a singleton. -/
theorem not_sigmaRelative : ¬CoverGames.SigmaRelative (Point d) := by
  rintro ⟨⟨K, he, hk⟩⟩
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    (countable_iUnion fun n ↦ countable_union (wayBelowOpen_univ_of_relative (hk n)))
  have h : atom d b ∈ ⋃ n, K n := by rw [he]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact lt_irrefl b (hb (mem_iUnion.mpr ⟨n, _, hn, rfl⟩))

/-- In particular the space is not σ-compact. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace (Point d) :=
  fun _ ↦ not_sigmaRelative (d := d) CoverGames.sigmaRelative_of_sigmaCompact

private theorem open_row {U : Set (Point d)} (ho : IsOpen U) {r : Point d} (hr : r ∈ U)
    {a : d.active} {n : ℕ} (h : ∀ k, (d.row a).block k ∈ stage d n) :
    ∃ k, ∀ x : Point d, x.val = r.val ∪ (d.row a).block k → x ∈ U := by
  let y (k : ℕ) : Point d := ⟨r.val ∪ (d.row a).tail k,
    pair_mem r.property (mem_iUnion.mpr ⟨_, tail_mem d h k⟩)⟩
  have hm : Monotone y := by
    intro i j hij
    change (y j).val ⊆ (y i).val
    rintro x (hx | hx)
    · exact Or.inl hx
    obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hx
    exact Or.inr (mem_iUnion₂.mpr ⟨k, hij.trans hk, hx⟩)
  have hsup : IsLUB (range y) r := by
    constructor
    · rintro _ ⟨k, rfl⟩
      exact (show r.val ⊆ (y k).val from subset_union_left)
    intro z hz
    change z.val ⊆ r.val
    intro i hi
    have hm (k) : i ∈ (y k).val := (show z.val ⊆ (y k).val from hz (mem_range_self k)) hi
    by_contra hn
    obtain ⟨k, _, hki⟩ := mem_iUnion₂.mp ((hm 0).resolve_left hn)
    obtain ⟨j, hkj, hji⟩ := mem_iUnion₂.mp ((hm (k+1)).resolve_left hn)
    exact lt_irrefl i ((d.row a).sep k j hkj i hki i hji)
  obtain ⟨hu, hd⟩ :=
    (Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mp ho
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hd trivial (range_nonempty _) hm.directed_le.directedOn_range hsup hr
  refine ⟨k, fun x hx ↦ hu (a := y k) ?_ hk⟩
  change x.val ⊆ (y k).val
  rw [hx]
  exact union_subset_union_right _ (fun _ hi ↦ mem_iUnion₂.mpr ⟨k, le_rfl, hi⟩)

private theorem concentrated {A B : Family} {n : ℕ} (h : Reduces A B (stage d n))
    (hb : B ⊆ ⋃ n, stage d n) {V : Set (Point d)} (ho : IsOpen V)
    (hv : ∀ x : Point d, x.val ∈ B → x ∈ V) :
    {x : Point d | x.val ∈ A ∧ x ∉ V}.Countable := by
  let W := {x : Point d | x.val ∈ A ∧ x ∉ V}
  by_contra hn
  have hc : Cardinal.mk I ≤ Cardinal.mk W := by
    have h1 : Cardinal.aleph0 < Cardinal.mk W :=
      lt_of_not_ge fun hh ↦ hn (Cardinal.mk_le_aleph0_iff.mp hh)
    simpa only [I, OmegaOne, RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph_one_le_iff.mpr h1
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hc
  let u (i : I) := (e i).val.val
  rcases h u (fun i ↦ (e i).property.1) with ⟨r, _, p, hp, hh⟩ | ⟨r, hr, p, _, hh⟩
  · obtain ⟨b, hb⟩ := exists_gt (p ⊥)
    exact (hb.trans_le (hp b)).ne (e.injective (Subtype.ext
      (Point.ext ((hh _).trans (hh _).symm))))
  choose t ht ht' hl he using hh
  obtain ⟨a, ha⟩ := d.guess (range t) (fun b ↦ ⟨t b, mem_range_self _,
    stage_countable d n _ (ht b), ht' b, hl b⟩)
  have hstage (k) : (d.row a).block k ∈ stage d n := by
    obtain ⟨i, h⟩ := ha k
    exact h ▸ ht i
  obtain ⟨k, hk⟩ := open_row ho (hv ⟨r, hb hr⟩ hr) hstage
  obtain ⟨i, hi⟩ := ha k
  exact (e (p i)).property.2 (hk _ (hi ▸ he i))

private theorem assign {J : Type} (e : J → ℕ) (he : Function.Injective e)
    {U : ℕ → Set (Set (Point d))} (hu : ∀ n, (U n).Nonempty)
    (w : J → Set (Point d)) (hw : ∀ j, w j ∈ U (e j)) :
    ∃ V : ℕ → Set (Point d), (∀ n, V n ∈ U n) ∧ ∀ j, V (e j) = w j := by
  choose W hW using hu
  refine ⟨Function.extend e w W, fun n ↦ ?_, he.extend_apply _ _⟩
  by_cases hn : ∃ j, e j = n
  · obtain ⟨j, rfl⟩ := hn
    rw [he.extend_apply]
    exact hw _
  rw [Function.extend_apply' _ _ _ hn]
  exact hW _

private def Selectable (d : System) (A : Family) : Prop :=
  ∀ U : ℕ → Set (Set (Point d)), (∀ n, Legal .point (U n)) →
    ∃ V : ℕ → Set (Point d), (∀ n, V n ∈ U n) ∧ ∀ x : Point d, x.val ∈ A → ∃ n, x ∈ V n

private theorem countable_selection {S : Set (Point d)} (h : S.Countable)
    (U : ℕ → Set (Set (Point d))) (hu : ∀ n, Legal .point (U n)) :
    ∃ V : ℕ → Set (Point d), (∀ n, V n ∈ U n) ∧ ∀ x ∈ S, ∃ n, x ∈ V n := by
  let : Countable S := h.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  choose w hw hs using fun x : S ↦ (hu (e x)).2.2.2 {x.val} ⟨x.val, rfl⟩
  obtain ⟨V, hv, heq⟩ := assign e he (fun n ↦ (hu n).1) w hw
  refine ⟨V, hv, fun x hx ↦ ⟨e ⟨x, hx⟩, ?_⟩⟩
  rw [heq]
  exact hs ⟨x, hx⟩ rfl

private theorem built_selection {A : Family} (h : Built (stage d) A) : Selectable d A := by
  induction h with
  | empty =>
    intro U hu
    choose V hv using fun n ↦ (hu n).1
    exact ⟨V, hv, fun _ h ↦ h.elim⟩
  | @many ι _ F _ ih =>
    intro U hu
    obtain ⟨e, he⟩ := Countable.exists_injective_nat (ι × ℕ)
    choose w hw hs using fun i ↦ ih i (fun n ↦ U (e (i,n))) (fun _ ↦ hu _)
    obtain ⟨V, hv, heq⟩ := assign e he (fun n ↦ (hu n).1)
      (fun j ↦ w j.1 j.2) (fun j ↦ hw j.1 j.2)
    refine ⟨V, hv, fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨n, hn⟩ := hs i x hi
    exact ⟨e (i,n), by rw [heq]; exact hn⟩
  | @step A B n _ hb hr ih =>
    intro U hu
    obtain ⟨W, hw, hs⟩ := ih (fun i ↦ U (2*i)) (fun _ ↦ hu _)
    have hc := concentrated hr hb.subset (isOpen_iUnion (fun i ↦ (hu _).2.1 _ (hw i)))
      (fun x hx ↦ mem_iUnion.mpr (hs x hx))
    obtain ⟨R, hr, he⟩ := countable_selection hc (fun i ↦ U (2*i+1)) (fun _ ↦ hu _)
    let f : ℕ ⊕ ℕ → ℕ := Sum.elim (fun i ↦ 2*i) (fun i ↦ 2*i+1)
    have hf : Function.Injective f := by
      rintro (i|i) (j|j) h <;> simp [f] at h ⊢ <;> omega
    obtain ⟨V, hv, heq⟩ := assign f hf (fun i ↦ (hu i).1) (Sum.elim W R)
      (by
        rintro (i|i)
        · exact hw i
        exact hr i)
    refine ⟨V, hv, fun x hx ↦ ?_⟩
    by_cases h : x ∈ ⋃ i, W i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact ⟨f (.inl i), by rw [heq]; exact hi⟩
    obtain ⟨i, hi⟩ := he x ⟨hx, h⟩
    exact ⟨f (.inr i), by rw [heq]; exact hi⟩

private theorem select (U : ℕ → Set (Set (Point d))) (hu : ∀ n, Legal .point (U n)) :
    ∃ V : ℕ → Set (Point d), (∀ n, V n ∈ U n) ∧ ∀ x, ∃ n, x ∈ V n := by
  obtain ⟨V, hv, hs⟩ := built_selection (.many (stage d) (stage_built d)) U hu
  exact ⟨V, hv, fun x ↦ hs x x.property⟩

/-- Single selections from open covers suffice. -/
theorem rothberger : Wins .point .one .sequence (Point d) := by
  classical
  choose! V hv hc using select (d := d)
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n h
    rw [show U = W from funext fun i ↦ h i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hc U hu x
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

private theorem common_lower {s : Set (Point d)} (hs : s.Finite) :
    ∃ x, ∀ y ∈ s, x ≤ y := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨zero d, by simp⟩
  | @insert a s _ _ ih =>
    obtain ⟨x, hx⟩ := ih
    refine ⟨⟨a.val ∪ x.val, pair_mem a.property x.property⟩, ?_⟩
    rintro y (rfl | hy)
    · exact (show y.val ⊆ y.val ∪ x.val from subset_union_left)
    exact (show y.val ⊆ x.val from hx y hy).trans subset_union_right

/-- Finite unions give a common lower bound for each finite family.
Consequently the same single selections work for ω-covers. -/
theorem omegaRothberger : Wins .omega .one .sequence (Point d) := by
  obtain ⟨V, hv, hc⟩ := (rothberger (d := d)).out
  refine ⟨V, hv, fun U hu ↦ ?_⟩
  have hpt (n) : Legal .point (U n) := by
    refine ⟨(hu n).1, (hu n).2.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (hu n).2.2.2 _ (finite_singleton x)
  obtain ⟨hr, hh⟩ := hc U hpt
  refine ⟨hr, fun s hs ↦ ?_⟩
  obtain ⟨x, hx⟩ := common_lower hs
  obtain ⟨u, hu', hxu⟩ := hh _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
  have ho := (hu n).2.1 _ ((hr n).1 hn)
  exact ⟨u, hu', fun y hy ↦ specLE_iff_forall_isOpen.mp (spec.mpr (hx y hy))
    u ho (hxu rfl)⟩

end TopologyByExample.ScottLadder
