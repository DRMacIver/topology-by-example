/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Basic
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Compact
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Uniformisation of a ladder system

The principle of *ladder uniformisation* says that some ladder system on a stationary set of
countable limit ordinals has the property that all families of functions from the ladders to the
natural numbers can be uniformised: there is one function on `ω₁` which almost agrees with each
member of the family.

* With Lindelöf cones it gives a completely normal Corson compactum which is not hereditarily
  paracompact. The levels of this compactum are copies of the space of cones, indexed by pairs
  `(x, n)`, and the ladder of `d` has the levels `(h d n, n)`. To select representatives for a set
  of tips one uniformises the numbers of cones which cover the cones of the tips.
* It gives a normal first countable `T₁` space with a closed discrete set of size at most `ℵ₁`
  whose points cannot be separated by disjoint open sets: attach each `d` to its ladder.

The construction of compacta from ladders is that of
`TopologyByExample.OpenProblems.Resolved.LadderCones`, written under the direction of Deklan
Webster, which adapts a construction of Gruenhage and Koszmider, Fund. Math. 149 (1996), 143–166.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Cardinal OnePoint

namespace TopologyByExample

namespace LadderCones

variable {A I : Type} {G : LSys A I}

open Sp

/-- If each point of a level is in countably many cones, then the compactification is a Corson
compactum. -/
theorem corson (G : LSys A I) (hc : ∀ n x, {w | x ∈ (G.L n).cone w}.Countable) :
    CorsonCompactSpace (OnePoint (Sp G)) := by
  obtain ⟨e, he, hs⟩ := embed G
  refine ⟨inferInstance, inferInstance, Index G, e, he, fun x ↦ Set.Countable.mono (hs x) ?_⟩
  induction x using OnePoint.rec with
  | infty => exact countable_empty.mono fun i h ↦ (infty_notMem i h).elim
  | coe x =>
    refine Set.Countable.mono (fun i h ↦ (clopens_mem _ _).1 h) (?_ : {i | x ∈ patch G i}.Countable)
    rcases x with a | ⟨n, x⟩
    · exact (patch_tip a).countable
    · refine Set.Countable.mono (patch_node n x) (((?_ : Set.Countable _).image _).union
        ((hc n x).image _))
      refine countable_of_injective_of_countable_image (f := fun a ↦ G.word a n)
        ((G.inj n).mono fun _ h ↦ h.2.1) ((hc n x).mono ?_)
      rintro _ ⟨a, ha, rfl⟩
      exact ha.2.2

end LadderCones

namespace ConeSpaces

/-- The countable ordinals, as the type for which the library states Fodor's lemma. -/
abbrev LadderIndex : Type := OrdinalCombinatorics.OmegaOne

/-- There are a stationary set `E` of countable ordinals and for each `d` in `E` a strictly
increasing sequence `h d` with supremum `d`, such that for all functions `F d` on the natural
numbers there is one function `u` on `ω₁` with `u (h d n) = F d n` for almost all `n`, for each `d`
in `E`. -/
def LadderUniformisation : Prop :=
  ∃ (E : Set LadderIndex) (h : LadderIndex → ℕ → LadderIndex), IsStationary E ∧
    (∀ d ∈ E, StrictMono (h d) ∧ (∀ n, h d n < d) ∧ ∀ b < d, ∃ n, b < h d n) ∧
    ∀ F : LadderIndex → ℕ → ℕ, ∃ u : LadderIndex → ℕ, ∀ d ∈ E, ∀ᶠ n in atTop, u (h d n) = F d n

/-- A regressive function on a stationary set takes some value uncountably often. -/
theorem exists_uncountable_fiber {E : Set LadderIndex} (hE : IsStationary E)
    {g : LadderIndex → LadderIndex} (hg : ∀ d ∈ E, g d < d) :
    ∃ x, ¬ {d ∈ E | g d = x}.Countable := by
  obtain ⟨x, hx⟩ := CompactHausdorff.fodor_omegaOne hE hg
  refine ⟨x, fun hc ↦ ?_⟩
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable hc
  obtain ⟨d, hd, hd'⟩ := hx (isClub_Ici b)
  exact (show d < b from hb hd).not_ge hd'

theorem mk_ladderIndex : #LadderIndex = ℵ₁ := by
  change #(Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)).ToType = _
  rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]

/-- Lindelöf cones and ladder uniformisation give a system of ladders of cones where each point of
a level is in countably many clopen sets. -/
theorem LadderUniformisation.exists_lsys (hU : LadderUniformisation) (hL : LindelofCones) :
    ∃ (A I : Type) (G : LadderCones.LSys A I), ∀ n x, {w | x ∈ (G.L n).cone w}.Countable := by
  classical
  obtain ⟨E, h, hE, hh, hu⟩ := hU
  obtain ⟨Y, _, C, B, hY⟩ := hL
  obtain ⟨φ⟩ : Nonempty (LadderIndex ≃ OmegaOne) :=
    Cardinal.eq.1 (mk_ladderIndex.trans mk_omegaOne.symm)
  refine ⟨E, LadderIndex × ℕ,
    { Label := Option (OmegaOne ⊕ ℕ)
      L := fun _ ↦ hY.layer
      p := Prod.snd
      X := fun d ↦ {i | h d i.2 = i.1}
      word := fun d _ ↦ Option.some (.inl (φ d))
      nonempty := fun d _ _ ↦ hY.nonempty (φ d)
      inj := fun _ _ _ _ _ he ↦
        Subtype.ext (φ.injective (Sum.inl.inj (Option.some.inj he)))
      low := fun d k ↦ ?_
      unbounded := fun d k ↦ ⟨(h d k, k), rfl, le_rfl⟩
      select := fun S ↦ ?_
      crowded := fun g hg ↦ ?_ }, fun _ ↦ hY.countable_label⟩
  · refine ((finite_Iio k).image fun n ↦ (h d n, n)).subset ?_
    rintro ⟨x, n⟩ ⟨hx, hn⟩
    exact ⟨n, hn, Prod.ext hx rfl⟩
  · let T : LadderIndex × ℕ → Set E := fun i ↦ {b | b ∈ S ∧ h b i.2 = i.1}
    obtain ⟨e, f, hf⟩ := hY.exists_enums fun i ↦ (fun b : E ↦ φ b) '' T i
    obtain ⟨u, hu⟩ := hu fun d n ↦
      if d ∈ ((↑) : E → LadderIndex) '' S then f (φ d) (h d n, n) + 1 else 0
    refine ⟨fun i ↦ {b | b ∈ T i ∧ ∃ j < u i.1, e i j = φ b}, fun i ↦ ?_, fun i b hb ↦ hb.1,
      fun d ↦ ?_⟩
    · refine Set.Finite.of_finite_image (f := fun b : E ↦ φ b)
        (((finite_Iio (u i.1)).image (e i)).subset ?_)
        fun _ _ _ _ he ↦ Subtype.ext (φ.injective he)
      rintro _ ⟨b, ⟨-, j, hj, hb⟩, rfl⟩
      exact ⟨j, hj, hb⟩
    · obtain ⟨k, hk⟩ := eventually_atTop.1 (hu d d.property)
      refine ⟨k, ?_⟩
      rintro ⟨x, n⟩ (rfl : h d n = x) hn
      have hd := hk n hn
      refine ⟨fun hdS y hy ↦ ?_, fun hdS ↦ ?_⟩
      · rw [ite_eq_left (mem_image_of_mem _ hdS)] at hd
        obtain ⟨hD, hC⟩ := hf (φ d) (h d n, n) ⟨d, ⟨hdS, rfl⟩, rfl⟩
        obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (hC hy)
        obtain ⟨b, hb, hbj⟩ := hD j
        refine mem_iUnion₂.2 ⟨b, ⟨hb, j, ?_, hbj.symm⟩, ?_⟩
        · exact hd ▸ Nat.lt_succ_of_le hj
        · change y ∈ C (φ b)
          rwa [show φ b = e (h d n, n) j from hbj]
      · rw [ite_eq_right (by
          rintro ⟨b, hb, he⟩
          exact hdS (Subtype.ext he ▸ hb))] at hd
        refine eq_empty_of_forall_notMem ?_
        rintro b ⟨-, j, hj, -⟩
        exact Nat.not_lt_zero j (hd ▸ hj)
  · have hg' (d : LadderIndex) (hd : d ∈ E) : (g ⟨d, hd⟩).1 < d :=
      (hg ⟨d, hd⟩).symm.trans_lt ((hh d hd).2.1 _)
    obtain ⟨x, hx⟩ := exists_uncountable_fiber hE
      (g := fun d ↦ if hd : d ∈ E then (g ⟨d, hd⟩).1 else d) fun d hd ↦ by
        simpa only [hd, dite_true] using hg' d hd
    by_contra! hn
    refine hx (((countable_iUnion fun n : ℕ ↦ (hn (x, n)).countable).image Subtype.val).mono ?_)
    rintro d ⟨hd, hdx⟩
    simp only [hd, dite_true] at hdx
    exact ⟨⟨d, hd⟩, mem_iUnion.2 ⟨(g ⟨d, hd⟩).2, Prod.ext hdx rfl⟩, rfl⟩

/-- If there are Lindelöf cones and ladder uniformisation holds, then there is a completely normal
Corson compactum which is not hereditarily paracompact. -/
theorem LadderUniformisation.exists_corsonCompactum (hU : LadderUniformisation)
    (hL : LindelofCones) : OpenProblems.FrontierMined.ChFrontier24NotHparAndT5AndCorson := by
  obtain ⟨A, I, G, hG⟩ := hU.exists_lsys hL
  exact ⟨OnePoint (LadderCones.Sp G), inferInstance, inferInstance, inferInstance,
    LadderCones.not_hereditarilyParacompact G, LadderCones.completelyNormal G,
    LadderCones.corson G hG⟩

assert_standard_axioms LadderUniformisation.exists_corsonCompactum

section LadderSpace

open FilterAttachment

variable {I : Type} {E : Set LadderIndex} {h : LadderIndex → ℕ → I}

/-- The space where each `d` in `E` is attached to the ladder `h d`. All other points are
isolated. -/
abbrev LadderSpace (E : Set LadderIndex) (h : LadderIndex → ℕ → I) : Type :=
  Space fun d : E ↦ map (h d) atTop

theorem firstCountable_ladderSpace : FirstCountableTopology (LadderSpace E h) where
  nhds_generated_countable
    | .lower b => by
      rw [isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_lower _ b)]
      infer_instance
    | .upper d => by
      have hb : (𝓝 (Space.upper d : LadderSpace E h)).HasBasis (fun _ : ℕ ↦ True)
          fun n ↦ basic _ d (h d '' Ici n) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
        · obtain ⟨U, hUs, hU, hd⟩ := mem_nhds_iff.1 hs
          obtain ⟨n, hn⟩ := eventually_atTop.1 (mem_map.1 (hU d hd))
          refine ⟨n, trivial, Subset.trans ?_ hUs⟩
          rintro _ (⟨_, ⟨m, hm, rfl⟩, rfl⟩ | rfl)
          · exact hn m hm
          · exact hd
        · rintro ⟨n, -, hn⟩
          refine mem_of_superset ((isOpen_basic _ d ?_).mem_nhds (Or.inr rfl)) hn
          exact mem_map.2 (mem_of_superset (Ici_mem_atTop n) fun m hm ↦ mem_image_of_mem _ hm)
      exact hb.isCountablyGenerated

theorem t1_ladderSpace_of_injective (hh : ∀ d ∈ E, Function.Injective (h d)) :
    T1Space (LadderSpace E h) where
  t1
    | .lower b => by
      rw [← isOpen_compl_iff]
      intro d _
      have he : ∀ᶠ n in atTop, h d n ≠ b := by
        by_cases hb : ∃ n, h d n = b
        · obtain ⟨n, rfl⟩ := hb
          exact (eventually_gt_atTop n).mono fun m hm ↦ (hh d d.property).ne hm.ne'
        · exact Eventually.of_forall fun n hn ↦ hb ⟨n, hn⟩
      exact mem_map.2 (he.mono fun n hn he ↦ hn (Space.lower.inj he))
    | .upper d => by
      rw [← image_singleton]
      exact isClosed_upper _ {d}

theorem t1_ladderSpace {h : LadderIndex → ℕ → LadderIndex} (hh : ∀ d ∈ E, StrictMono (h d)) :
    T1Space (LadderSpace E h) :=
  t1_ladderSpace_of_injective fun d hd ↦ (hh d hd).injective

/-- Eventual agreement on constant binary colours suffices for normality. -/
theorem normal_ladderSpace_of_binary
    (hu : ∀ A : Set LadderIndex, ∃ u : I → Prop,
      ∀ d ∈ E, ∀ᶠ n in atTop, u (h d n) ↔ d ∈ A) :
    NormalSpace (LadderSpace E h) where
  normal A B hA hB hAB := by
    classical
    obtain ⟨v, hv⟩ := hu (Subtype.val '' {d : E | Space.upper d ∈ A})
    let u (i : I) := if v i then 1 else 2
    have hopen (P : Set (LadderSpace E h)) (Q : Set (LadderSpace E h)) (hQ : IsClosed Q) (c : ℕ)
        (hPQ : ∀ d : E, Space.upper d ∈ P → Space.upper d ∉ Q ∧ ∀ᶠ n in atTop, u (h d n) = c) :
        IsOpen (P ∪ Space.lower '' {b | u b = c ∧ Space.lower b ∉ Q}) := by
      rintro d (hd | ⟨_, -, hd⟩)
      · obtain ⟨hdQ, hdc⟩ := hPQ d hd
        have h1 := mem_map.1 (hQ.isOpen_compl d hdQ)
        exact mem_map.2 (mem_of_superset (inter_mem h1 hdc) fun n hn ↦
          Or.inr ⟨_, ⟨hn.2, hn.1⟩, rfl⟩)
      · cases hd
    refine ⟨_, _, hopen A B hB 1 fun d hd ↦ ⟨disjoint_left.1 hAB hd, ?_⟩,
      hopen B A hA 2 fun d hd ↦ ⟨disjoint_right.1 hAB hd, ?_⟩, subset_union_left,
      subset_union_left, disjoint_left.2 ?_⟩
    · exact (hv d d.property).mono fun _ hn ↦ ite_eq_left (hn.mpr ⟨d, hd, rfl⟩)
    · refine (hv d d.property).mono fun _ hn ↦ ite_eq_right (mt hn.mp ?_)
      rintro ⟨d', hd', he⟩
      exact disjoint_right.1 hAB hd (Subtype.ext he ▸ hd')
    · rintro x (hx | ⟨b, ⟨hb, hbB⟩, rfl⟩) (hx' | ⟨c, ⟨hc, hcA⟩, he⟩)
      · exact disjoint_left.1 hAB hx hx'
      · exact hcA (he ▸ hx)
      · exact hbB hx'
      · cases he
        exact absurd (hb.symm.trans hc) (by decide)

theorem normal_ladderSpace {h : LadderIndex → ℕ → LadderIndex}
    (hu : ∀ F : LadderIndex → ℕ → ℕ, ∃ u : LadderIndex → ℕ,
      ∀ d ∈ E, ∀ᶠ n in atTop, u (h d n) = F d n) :
    NormalSpace (LadderSpace E h) := by
  classical
  refine normal_ladderSpace_of_binary fun A ↦ ?_
  obtain ⟨u, hu⟩ := hu fun d _ ↦ if d ∈ A then 1 else 0
  refine ⟨fun i ↦ u i = 1, fun d hd ↦ (hu d hd).mono fun n hn ↦ ?_⟩
  simp [hn]

/-- Disjoint neighbourhoods of the upper points give a choice of distinct terms. -/
theorem exists_injective_selection_of_cwh
    (hF : OpenProblems.Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh)
    (hh : ∀ d ∈ E, Function.Injective (h d)) (hn : NormalSpace (LadderSpace E h)) :
    ∃ n : LadderIndex → ℕ, InjOn (fun d ↦ h d (n d)) E := by
  let up : E → LadderSpace E h := FilterAttachment.Space.upper
  have hup : Function.Injective up := fun _ _ he ↦ FilterAttachment.Space.upper.inj he
  have hcl (s : Set E) : IsClosed (up '' s) := FilterAttachment.isClosed_upper _ s
  have hD : IsDiscrete (range up) := by
    refine ⟨discreteTopology_iff_forall_isClosed.2 fun s ↦ ?_⟩
    have hs : s = Subtype.val ⁻¹' (up '' (up ⁻¹' (Subtype.val '' s))) := by
      ext ⟨_, d, rfl⟩
      constructor
      · exact fun hd ↦ ⟨d, ⟨_, hd, rfl⟩, rfl⟩
      · rintro ⟨d', ⟨x, hx, hxd⟩, he⟩
        exact (Subtype.ext (hxd.trans he) : x = ⟨up d, _⟩) ▸ hx
    rw [hs]
    exact (hcl _).preimage continuous_subtypeVal
  obtain ⟨U, hU, hdis⟩ := hF (LadderSpace E h) hn
    (t1_ladderSpace_of_injective hh) firstCountable_ladderSpace (range up)
    (image_univ ▸ hcl univ) hD
    (mk_range_le.trans ((mk_set_le E).trans mk_ladderIndex.le))
  have hm (d : LadderIndex) : ∃ n, ∀ hd : d ∈ E,
      FilterAttachment.Space.lower (h d n) ∈ U ⟨up ⟨d, hd⟩, mem_range_self _⟩ := by
    by_cases hd : d ∈ E
    · have he : ∀ᶠ n in atTop, FilterAttachment.Space.lower (h d n) ∈
          U ⟨up ⟨d, hd⟩, mem_range_self _⟩ :=
        mem_map.1 ((hU ⟨up ⟨d, hd⟩, mem_range_self _⟩).1 ⟨d, hd⟩
          (hU ⟨up ⟨d, hd⟩, mem_range_self _⟩).2)
      obtain ⟨n, hn⟩ := he.exists
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hd h).elim⟩
  choose n hn using hm
  refine ⟨n, fun a ha b hb he ↦ ?_⟩
  by_contra hab
  have hne : (⟨up ⟨a, ha⟩, mem_range_self _⟩ : range up) ≠ ⟨up ⟨b, hb⟩, mem_range_self _⟩ :=
    fun he ↦ hab (congrArg Subtype.val (hup (congrArg Subtype.val he)))
  change h a (n a) = h b (n b) at he
  exact disjoint_left.1 (hdis hne) (hn a ha)
    ((congrArg FilterAttachment.Space.lower he).symm ▸ hn b hb)

end LadderSpace

/-- Ladder uniformisation gives a normal first countable `T₁` space which is not
`ℵ₁`-collectionwise Hausdorff. -/
theorem LadderUniformisation.not_collectionwiseHausdorff (hU : LadderUniformisation) :
    ¬ OpenProblems.Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh := by
  obtain ⟨E, h, hE, hh, hu⟩ := hU
  intro hF
  obtain ⟨n, hn⟩ := exists_injective_selection_of_cwh hF
    (fun d hd ↦ (hh d hd).1.injective) (normal_ladderSpace hu)
  obtain ⟨x, hx⟩ := exists_uncountable_fiber hE (g := fun d ↦ h d (n d))
    fun d hd ↦ (hh d hd).2.1 _
  exact hx (Set.Subsingleton.countable fun _ ha _ hb ↦ hn ha.1 hb.1 (ha.2.trans hb.2.symm))

assert_standard_axioms LadderUniformisation.not_collectionwiseHausdorff

end ConeSpaces

end TopologyByExample
