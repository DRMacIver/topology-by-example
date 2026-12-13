/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Basis

/-!
# A compact domain whose pointwise function space fails submeta-Lindelöfness

Dow, Junnila and Pelant, *Weak covering properties of weak topologies*,
Proc. London Math. Soc. (3) 75 (1997), 349–368, give the stronger failure of
weak submeta-Lindelöfness on `Cₚ(βω₂)` (introduction, see also Example 2.10
of the authors' manuscript for a compact quotient). Here we give a direct
argument using that every refinement layer is a cover.

The indicators of the initial segments form a closed discrete family.
Refining a cover which separates them specifies countably many ultrafilter
coordinates at each cut. After pressing down at cuts of cofinality `ω₁`,
one bounded union of intervals realizes all the prescribed values for
uncountably many cuts simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0445
open DowkerAlephTwo TkachukCpVol4

private abbrev Point := Ultrafilter Omega2
private abbrev Functions := CpSpace Point

private noncomputable def liftSet (A : Set Omega2) : Functions :=
  ⟨{p : Point | A ∈ p}.indicator (fun _ ↦ 1),
    IsClopen.continuous_indicator
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩ continuous_const⟩

private theorem liftSet_one {A : Set Omega2} {p : Point} (hp : A ∈ p) :
    (liftSet A).val p = 1 :=
  indicator_of_mem (s := {p : Point | A ∈ p}) hp (fun _ ↦ (1 : ℝ))

private theorem liftSet_zero {A : Set Omega2} {p : Point} (hp : A ∉ p) :
    (liftSet A).val p = 0 :=
  indicator_of_notMem (s := {p : Point | A ∈ p}) hp (fun _ ↦ (1 : ℝ))

private noncomputable def cut (i : Omega2) : Functions := liftSet (Iio i)

private def cover : Set (Set Functions) :=
  {U | IsOpen U ∧ ∀ i j, cut i ∈ U → cut j ∈ U → i = j}

/-- Compactness handles the limit cuts. At a single coordinate with value one
we can exclude every cut indexed by a principal point with value one. -/
private theorem exclude_ones (g : Functions) :
    ∃ U : Set Functions, IsOpen U ∧ g ∈ U ∧ ∀ i, cut i ∈ U → g.val (pure i) ≠ 1 := by
  let S := {i : Omega2 | g.val (pure i) = 1}
  by_cases hs : S.Nonempty
  · have : Nonempty S := hs.to_subtype
    let B (i : S) := {p : Point | Iio i.val ∈ p}
    have hm : Monotone B := fun _ _ hij _ hp ↦ mem_of_superset hp (Iio_subset_Iio hij)
    have hk : IsCompact (g.val ⁻¹' {1}) :=
      (isClosed_singleton.preimage g.property).isCompact
    have hmiss : ¬ g.val ⁻¹' {1} ⊆ ⋃ i, B i := by
      intro hc
      obtain ⟨i, hi⟩ := hk.elim_directed_cover B (fun _ ↦ ultrafilter_isOpen_basic _)
        hc hm.directed_le
      exact lt_irrefl i.val (Ultrafilter.mem_pure.mp (hi (show pure i.val ∈ g.val ⁻¹' {1}
        from i.property)))
    obtain ⟨p, hp, hn⟩ := not_subset.mp hmiss
    refine ⟨{f : Functions | f.val p ≠ 0}, isOpen_ne_fun (TbeOp3534.continuous_eval p)
      continuous_const, ?_, ?_⟩
    · exact (show g.val p = 1 from hp).trans_ne one_ne_zero
    · intro i hi he
      exact hi (liftSet_zero fun h ↦ hn (mem_iUnion.mpr ⟨⟨i, he⟩, h⟩))
  · exact ⟨univ, isOpen_univ, mem_univ _, fun i _ h ↦ hs ⟨i, h⟩⟩

private theorem cover_all : ⋃₀ cover = Set.univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  obtain ⟨U, ho, hg, hu⟩ := exclude_ones g
  let S := {i : Omega2 | g.val (pure i) ≠ 1}
  by_cases hs : S.Nonempty
  · let b := wellFounded_lt.min S hs
    let V := {f : Functions | f.val (pure b) ≠ 1}
    have hv : IsOpen V := isOpen_ne_fun (TbeOp3534.continuous_eval (pure b)) continuous_const
    have he : ∀ i, cut i ∈ U ∩ V → i = b := by
      intro i hi
      refine le_antisymm (le_of_not_gt fun h ↦ hi.2 (liftSet_one
        (Ultrafilter.mem_pure.mpr h))) ?_
      exact not_lt.mp (wellFounded_lt.not_lt_min S (hu i hi.1))
    exact mem_sUnion.mpr ⟨U ∩ V, ⟨ho.inter hv, fun i j hi hj ↦
      (he i hi).trans (he j hj).symm⟩, hg, wellFounded_lt.min_mem S hs⟩
  · exact mem_sUnion.mpr ⟨U, ⟨ho, fun i _ hi _ ↦ (hs ⟨i, hu i hi⟩).elim⟩, hg⟩

/-- A countable set of probes at a cut of cofinality `ω₁` has a common
earlier cut for every probe already containing an earlier segment. -/
private theorem lower_bound (i : Omega2) (hi : i ∈ E) (P : Set Point) (hP : P.Countable) :
    ∃ a < i, ∀ p ∈ P, (∃ j < i, Iio j ∈ p) → Iio a ∈ p := by
  let Q := {p ∈ P | ∃ j < i, Iio j ∈ p}
  have : Countable Q := hP.mono (sep_subset _ _)
  choose j hj hp using fun p : Q ↦ p.property.2
  obtain ⟨a, ha, he⟩ := exists_bound_of_mem_E hi (countable_range j)
    (by rintro _ ⟨p, rfl⟩; exact hj p)
  refine ⟨a, ha, fun p hp' h ↦ ?_⟩
  let q : Q := ⟨p, hp', h⟩
  exact mem_of_superset (hp q) (Iio_subset_Iio (he _ (mem_range_self q)).le)

/-- The analogous upper bound includes all the probes which see any
bounded set, including those which first see a cut above `i`. -/
private theorem upper_bound (i : Omega2) (P : Set Point) (hP : P.Countable) :
    ∃ b > i, ∀ p ∈ P, (∃ j, Iio j ∈ p) → Iio b ∈ p := by
  let Q := {p ∈ P | ∃ j, Iio j ∈ p}
  have : Countable Q := hP.mono (sep_subset _ _)
  choose j hj using fun p : Q ↦ p.property.2
  obtain ⟨b, he⟩ := exists_gt_of_countable ((countable_range j).insert i)
  refine ⟨b, he i (mem_insert _ _), fun p hp h ↦ ?_⟩
  let q : Q := ⟨p, hp, h⟩
  exact mem_of_superset (hj q) (Iio_subset_Iio
    (he _ (mem_insert_of_mem _ (mem_range_self q))).le)

private theorem bounded (f : Omega1 → Omega2) : ∃ b, ∀ α, f α < b := by
  by_contra! hn
  have hc : IsCofinal (range f) := fun x ↦ by
    obtain ⟨a, ha⟩ := hn x
    exact ⟨f a, mem_range_self _, ha⟩
  have h : Order.cof Omega2 ≤ #Omega1 := (Order.cof_le hc).trans mk_range_le
  rw [cof_omega2, mk_omega1] at h
  exact (Order.lt_succ _).not_ge h

/-- At every countable stage choose a left endpoint beyond all previously
specified right endpoints. -/
private theorem intervals (s b : Omega2 → Omega2) :
    ∃ a : Omega1 → Omega2, ∀ ξ η, ξ < η → b (s (a ξ)) < a η := by
  have aux (η : Omega1) (u : ∀ ξ : Omega1, ξ < η → Omega2) :
      ∃ t, ∀ ξ (h : ξ < η), b (s (u ξ h)) < t := by
    have : Countable (Iio η) := countable_Iio_omega1 η
    obtain ⟨t, ht⟩ := exists_gt_of_countable
      (countable_range fun ξ : Iio η ↦ b (s (u ξ.val ξ.property)))
    exact ⟨t, fun ξ h ↦ ht _ (mem_range_self (⟨ξ, h⟩ : Iio η))⟩
  let step (η) (u) := (aux η u).choose
  let a : Omega1 → Omega2 := wellFounded_lt.fix step
  refine ⟨a, fun ξ η h ↦ ?_⟩
  have he : a η = step η (fun ζ _ ↦ a ζ) := wellFounded_lt.fix_eq step η
  rw [he]
  exact (aux η (fun ζ _ ↦ a ζ)).choose_spec ξ h

/-- One indicator realizes the requested values on uncountably many of
the countable coordinate sets. The interval ending at `i ξ` is essential
for an ultrafilter seeing this cut but no earlier one. -/
private theorem simultaneous (P : Omega2 → Set Point) (hP : ∀ i, (P i).Countable) :
    ∃ (g : Functions) (i : Omega1 → Omega2), StrictMono i ∧
      ∀ ξ, EqOn g.val (cut (i ξ)).val (P (i ξ)) := by
  classical
  choose! d hd hl using fun j (hj : j ∈ E) ↦ lower_bound j hj (P j) (hP j)
  obtain ⟨γ, hγ⟩ := exists_cofinal_fiber hd
  choose s hs hs' hgt using fun x ↦ hγ (max γ x)
  choose b hb hu using fun j ↦ upper_bound j (P j) (hP j)
  obtain ⟨a, ha⟩ := intervals s b
  let i := fun ξ ↦ s (a ξ)
  have hγi (ξ) : γ < i ξ := (le_max_left γ _).trans_lt (hgt (a ξ))
  have hai (ξ) : a ξ < i ξ := (le_max_right γ _).trans_lt (hgt (a ξ))
  have hm : StrictMono i := fun ξ η h ↦
    (hb (i ξ)).trans ((ha ξ η h).trans (hai η))
  let A := Iio γ ∪ ⋃ ξ, Ico (a ξ) (i ξ)
  obtain ⟨B, hB⟩ := bounded i
  refine ⟨liftSet A, i, hm, fun ξ p hp ↦ ?_⟩
  by_cases hc : Iio (i ξ) ∈ p
  · refine (liftSet_one ?_).trans (liftSet_one hc).symm
    by_cases he : Iio (a ξ) ∈ p
    · have hg : Iio γ ∈ p := by
        rw [← hs' (a ξ)]
        exact hl _ (hs (a ξ)) p hp ⟨_, hai ξ, he⟩
      exact mem_of_superset hg subset_union_left
    · refine mem_of_superset (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr he)) ?_
      intro x hx
      exact Or.inr (mem_iUnion.mpr ⟨ξ, not_lt.mp hx.2, hx.1⟩)
  · refine (liftSet_zero ?_).trans (liftSet_zero hc).symm
    intro hA
    have hiB : Iio B ∈ p := by
      refine mem_of_superset hA ?_
      rintro x (hx | hx)
      · exact lt_trans hx ((hγi ξ).trans (hB ξ))
      · obtain ⟨η, hη⟩ := mem_iUnion.mp hx
        exact hη.2.trans (hB η)
    have hbi := hu (i ξ) p hp ⟨_, hiB⟩
    refine hc (mem_of_superset (inter_mem hA hbi) ?_)
    rintro x ⟨hx | hx, hxb⟩
    · exact lt_trans hx (hγi ξ)
    · obtain ⟨η, hη⟩ := mem_iUnion.mp hx
      rcases le_or_gt η ξ with h | h
      · exact hη.2.trans_le (hm.monotone h)
      · exact ((ha ξ η h).not_ge (hη.1.trans (le_of_lt hxb))).elim

private theorem probes (g : Functions) (V : ℕ → Set Functions)
    (ho : ∀ n, IsOpen (V n)) (hg : ∀ n, g ∈ V n) :
    ∃ P : Set Point, P.Countable ∧ ∀ f : Functions, EqOn f.val g.val P → ∀ n, f ∈ V n := by
  choose F u hu hs using fun n ↦ TbeOp3534.exists_finset_of_isOpen (ho n) (hg n)
  refine ⟨⋃ n, (F n : Set Point), countable_iUnion fun n ↦ (F n).countable_toSet,
    fun f hf n ↦ hs n f fun p hp ↦ ?_⟩
  rw [hf (mem_iUnion.mpr ⟨n, hp⟩)]
  exact (hu n p hp).2

/-- On the compact space of ultrafilters on the discrete set `ω₂`, the
pointwise topology on continuous real functions is not submeta-Lindelöf. -/
theorem not_submetaLindelof :
    ¬ IsSubmetaLindelof (CpSpace (Ultrafilter Omega2)) := by
  intro h
  obtain ⟨𝒱, hV, hcount⟩ := h cover (fun _ hU ↦ hU.1) cover_all
  have hex (i : Omega2) (n : ℕ) : ∃ V ∈ 𝒱 n, cut i ∈ V :=
    mem_sUnion.mp ((hV n).2.symm ▸ mem_univ _)
  choose V hv hc using hex
  have hinj (n : ℕ) : Function.Injective (fun i ↦ V i n) := by
    intro i j he
    change V i n = V j n at he
    obtain ⟨U, hU, hs⟩ := ((hV n).1 (V i n) (hv i n)).2
    exact hU.2 i j (hs (hc i n)) (hs (he.symm ▸ hc j n))
  choose P hp hg using fun i ↦ probes (cut i) (V i)
    (fun n ↦ ((hV n).1 _ (hv i n)).1) (hc i)
  obtain ⟨g, i, hi, he⟩ := simultaneous P hp
  obtain ⟨n, hn⟩ := hcount g
  let T := {U ∈ 𝒱 n | g ∈ U}
  let e : Omega1 → T := fun ξ ↦ ⟨V (i ξ) n, hv _ _, hg _ g (he ξ) n⟩
  have hin : Function.Injective e := fun _ _ heq ↦
    hi.injective (hinj n (congrArg Subtype.val heq))
  have hle : #Omega1 ≤ ℵ₀ :=
    (mk_le_of_injective hin).trans (le_aleph0_iff_set_countable.mpr hn)
  rw [mk_omega1] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- Negative answer to Arhangel'skii's question (Tkachuk, Vol. 4, 4.7.2, TBE-OP-0445). -/
theorem disproved : ¬ CompactCpSubmetaLindelof :=
  fun h ↦ not_submetaLindelof (h _ inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp0445
