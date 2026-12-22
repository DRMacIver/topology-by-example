/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import all TopologyByExample.Spaces.BiconnectedGroups.Example
import TopologyByExample.Spaces.VanMill.Main
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import Mathlib.Topology.Separation.Connected

/-!
# Periodicity on the square of a Boolean translation group

For a continuous self-map of van Mill's subgroup, the graph of the input, output
and displacement admits a countable cover by coordinate fibres. Otherwise Mycielski's
construction produces a compact Cantor set in its closure on which all three
coordinates are injective. The input projection meets the subgroup in continuum
many points, contradicting the small cover given by the diagonal construction.

Van Mill's selection argument now applies in ZFC. On the square every continuous map,
up to translation, takes each coordinate to a sum of a subset of the inputs. Two
iterates of a homeomorphism must therefore differ by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.VanMillPeriodicSquare

open BiconnectedGroups.Mycielski in
private theorem cantorset {X Y : Type} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    [Nonempty X] [TopologicalSpace Y] [T2Space Y] (p : Fin 3 → X → Y)
    (hp : ∀ i, Continuous (p i))
    (hv : ∀ i x, ∀ U ∈ 𝓝 x, ∃ y ∈ U, p i y ≠ p i x) :
    ∃ F : (ℕ → Bool) → X, Continuous F ∧ ∀ i, Injective (p i ∘ F) := by
  classical
  let := upgradeIsCompletelyMetrizable X
  have : PerfectSpace X := by
    constructor
    rw [preperfect_iff_nhds]
    intro x _ U hu
    obtain ⟨y, hy, he⟩ := hv 0 x U hu
    exact ⟨y, ⟨hy, trivial⟩, fun h ↦ he (congrArg _ h)⟩
  let R (i : Fin 3) := {w : Bool → X | p i (w false) = p i (w true)}
  have hc (i : Fin 3) : IsClosed (R i) :=
    isClosed_eq ((hp i).comp (continuous_apply false)) ((hp i).comp (continuous_apply true))
  have hn (i : Fin 3) : IsNowhereDense (R i) := by
    rw [isNowhereDense_iff_forall_notMem_nhds, (hc i).closure_eq]
    intro w hw h
    let g (z : X) := fun b : Bool ↦ if b then w true else z
    have hg : Continuous g := continuous_pi fun b ↦ by
      cases b
      · exact continuous_id
      · exact continuous_const
    have he : g (w false) = w := by funext b; cases b <;> rfl
    obtain ⟨z, hz, hne⟩ := hv i (w false) (g ⁻¹' R i)
      (hg.continuousAt.preimage_mem_nhds (he.symm ▸ h))
    exact hne ((show p i z = p i (w true) from hz).trans
      (show p i (w false) = p i (w true) from hw).symm)
  obtain ⟨L, _, hs⟩ := levels_exist R Fin.val hc hn Fin.val_injective
    (fun _ ↦ ⟨univ, isOpen_univ, univ_nonempty⟩)
  choose F hF using branch_point R Fin.val L hs
  refine ⟨F, ?_, ?_⟩
  · apply continuous_iff_continuousAt.mpr
    intro a
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
      |>.eventually (gt_mem_nhds hε)).exists
    have hi : Continuous (fun b ↦ initial b (n + 1)) :=
      continuous_pi fun j ↦ continuous_apply j.val
    filter_upwards [hi.continuousAt (isOpen_discrete {initial a (n + 1)} |>.mem_nhds
      (mem_singleton _))] with b hb
    have he : initial b (n + 1) = initial a (n + 1) := hb
    exact ((hs n).2.1 _ _ (hF b (n + 1)) _ (he.symm ▸ hF a (n + 1))).trans hn
  intro i a b he
  by_contra hab
  let t (j : Bool) := if j then b else a
  have ht : Injective t := by
    rintro (_ | _) (_ | _) <;> simp [t, hab, Ne.symm hab]
  obtain ⟨n, hn, hi⟩ := separated ht i.val
  let g : Bool ↪ Word (n + 1) := ⟨_, hi⟩
  let z := extend g (F ∘ t) (fun w ↦ (L (n + 1) w).property.2.some)
  have hz (w) : z w ∈ (L (n + 1) w).val := by
    by_cases h : ∃ j, g j = w
    · obtain ⟨j, rfl⟩ := h
      rw [show z (g j) = F (t j) from g.injective.extend_apply _ _ _]
      exact hF _ _
    rw [show z w = _ from extend_apply' _ _ _ h]
    exact (L (n + 1) w).property.2.some_mem
  apply ((hs n).2.2 z hz).2 i hn g
  rw [show z ∘ g = F ∘ t from extend_comp g.injective _ _]
  exact he

private def covered {X Y : Type} (w : X → Fin 3 → Y) (U : Set (Fin 3 → Y)) : Prop :=
  ∃ S : Set Y, S.Countable ∧ ∀ x, w x ∈ U → ∃ i, w x i ∈ S

private theorem perfect_matching {X Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    (w : X → Fin 3 → Y) (hn : ¬covered w univ) :
    ∃ F : (ℕ → Bool) → Fin 3 → Y, Continuous F ∧ range F ⊆ closure (range w) ∧
      ∀ i, Injective (fun a ↦ F a i) := by
  obtain ⟨B, hb, -, hbasis⟩ := exists_countable_basis (Fin 3 → Y)
  let V := {U ∈ B | covered w U}
  let D := ⋃ U ∈ V, U
  have hd : covered w D := by
    have : Countable V := (hb.mono (sep_subset _ _)).to_subtype
    choose S hs h using fun u : V ↦ u.property.2
    refine ⟨⋃ u, S u, countable_iUnion hs, fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp hx
    obtain ⟨i, hi⟩ := h ⟨U, hu⟩ x hxu
    exact ⟨i, mem_iUnion.mpr ⟨⟨U, hu⟩, hi⟩⟩
  obtain ⟨S, hs, h⟩ := hd
  let K := closure (range w \ D)
  have : IsCompletelyMetrizableSpace K := isClosed_closure.isCompletelyMetrizableSpace
  have : Nonempty K := by
    by_contra hem
    refine hn ⟨S, hs, fun x _ ↦ h x ?_⟩
    by_contra hx
    exact hem ⟨⟨_, subset_closure ⟨mem_range_self x, hx⟩⟩⟩
  let p (i : Fin 3) (x : K) := x.val i
  have hp (i) : Continuous (p i) := (continuous_apply i).comp continuous_subtypeVal
  have hv (i : Fin 3) (x : K) (U : Set K) (hu : U ∈ 𝓝 x) :
      ∃ y ∈ U, p i y ≠ p i x := by
    by_contra! hf
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨T, ht, htU⟩ := mem_comap.mp hu
    obtain ⟨W, hw, hxw, hwt⟩ := hbasis.mem_nhds_iff.mp ht
    obtain ⟨z, hz, -, hz'⟩ := mem_closure_iff.mp x.property _ (hbasis.isOpen hw) hxw
    apply hz'
    refine mem_iUnion₂.mpr ⟨W, ⟨hw, S ∪ {p i x}, hs.union (countable_singleton _), ?_⟩, hz⟩
    intro a ha
    by_cases hd : w a ∈ D
    · obtain ⟨j, hj⟩ := h a hd
      exact ⟨j, .inl hj⟩
    exact ⟨i, .inr (hf ⟨_, subset_closure ⟨mem_range_self a, hd⟩⟩ (htU (hwt ha)))⟩
  obtain ⟨F, hc, hi⟩ := cantorset p hp hv
  exact ⟨fun a ↦ (F a).val, continuous_subtypeVal.comp hc, range_subset_iff.mpr
    (fun a ↦ closure_mono sdiff_subset (F a).property), hi⟩

open VanMill

private abbrev H := Carrier

private def graph (f : H → H) (x : H) : Fin 3 → Plane :=
  ![x.val, (f x).val, (f x + x).val]

private theorem at_graph {f : H → H} (hf : Continuous f) {w : Fin 3 → Plane}
    (hw : w ∈ closure (range (graph f))) {x : H} (he : w 0 = x.val) :
    w = graph f x := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hw
  choose v hv using hu
  have hu' : graph f ∘ v = u := funext hv
  rw [← hu'] at ht
  have h0 := tendsto_pi_nhds.mp ht 0
  rw [he] at h0
  have htx : Tendsto v atTop (𝓝 x) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr h0
  have hc : Continuous (graph f) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_subtypeVal
    · exact continuous_subtypeVal.comp hf
    · exact continuous_subtypeVal.comp (hf.add continuous_id)
  exact tendsto_nhds_unique ht ((hc.tendsto x).comp htx)

private theorem countable_graph {f : H → H} (hf : Continuous f) :
    covered (graph f) univ := by
  by_contra hn
  obtain ⟨F, hc, hF, hi⟩ := perfect_matching _ hn
  let p := fun a ↦ F a 0
  let K := range p
  have hk : IsClosed K := (isCompact_range ((continuous_apply 0).comp hc)).isClosed
  have hcard : #K = 𝔠 := (mk_range_eq p (hi 0)).trans (by simp [mk_pi, two_power_aleph0])
  have hu : ¬ K.Countable := fun h ↦ aleph0_lt_continuum.not_ge
    (hcard.ge.trans (le_aleph0_iff_set_countable.mpr h))
  have hmany := construction.2.1 K hk hu
  obtain ⟨S, hs, ha⟩ := construction.2.2 ∅ countable_empty f hf.continuousOn
  let T := Subtype.val '' S
  have hT : #T < 𝔠 := mk_image_le.trans_lt hs
  let V (i : Fin 3) := (fun a ↦ F a i) ⁻¹' T
  have hv (i : Fin 3) : #(V i) < 𝔠 :=
    (mk_preimage_of_injective _ _ (hi i)).trans_lt hT
  have hsub : K ∩ (subgroup : Set Plane) ⊆ p '' (V 1 ∪ V 2) := by
    rintro _ ⟨⟨a, rfl⟩, hax⟩
    let x : H := ⟨p a, hax⟩
    have he := at_graph hf (hF (mem_range_self a)) (x := x) rfl
    refine ⟨a, ?_, rfl⟩
    rcases ha x (by simp) with h | h
    · left
      change F a 1 ∈ T
      rw [he]
      exact mem_image_of_mem _ h
    · right
      change F a 2 ∈ T
      rw [he]
      exact mem_image_of_mem _ h
  have hlt := (mk_union_le (V 1) (V 2)).trans_lt
    (add_lt_of_lt aleph0_le_continuum (hv 1) (hv 2))
  exact hlt.not_ge (hmany.ge.trans ((mk_le_mk_of_subset hsub).trans mk_image_le))

private theorem scalar {f : H → H} (hf : Continuous f) :
    (∃ a, ∀ x, f x = a) ∨ ∃ a, ∀ x, f x = x + a := by
  obtain ⟨S, hs, h⟩ := countable_graph hf
  let T : Set H := Subtype.val ⁻¹' S
  have ht : T.Countable := hs.preimage Subtype.val_injective
  have hcov : ∀ x ∈ (∅ : Set H)ᶜ, f x ∈ T ∪ f '' T ∨ f x + x ∈ T ∪ f '' T := by
    intro x _
    obtain ⟨i, hi⟩ := h x trivial
    fin_cases i
    · exact .inl (.inr ⟨x, hi, rfl⟩)
    · exact .inl (.inl hi)
    · exact .inr (.inl hi)
  simpa using constant_or_translation subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean ∅ countable_empty f hf.continuousOn _ (ht.union (ht.image f)) hcov

private abbrev X := H × H

private def row (i : Bool × Bool) (x : X) : H :=
  (if i.1 then x.1 else 0) + (if i.2 then x.2 else 0)

private theorem linear_part {f : H → H} (hf : Continuous f) :
    ∃ i : Bool, ∀ x : H, f x - f 0 = if i then x else 0 := by
  rcases scalar hf with ⟨a, ha⟩ | ⟨a, ha⟩
  · exact ⟨false, fun x ↦ by simp [ha]⟩
  · exact ⟨true, fun x ↦ by simp [ha]⟩

private theorem affine_row {f : X → H} (hf : Continuous f) :
    ∃ i, ∀ x : X, f x - f 0 = row i x := by
  obtain ⟨a, ha⟩ := linear_part (hf.comp (continuous_id.prodMk (continuous_const (y := 0))))
  obtain ⟨b, hb⟩ := linear_part (hf.comp ((continuous_const (y := 0)).prodMk continuous_id))
  refine ⟨(a, b), ?_⟩
  rintro ⟨x, y⟩
  let g (t : H) := f (x, t) - f (0, t)
  have hg : Continuous g := (hf.comp (continuous_const.prodMk continuous_id)).sub
    (hf.comp (continuous_const.prodMk continuous_id))
  have hfin : (range g).Finite := by
    apply ((finite_singleton x).insert (0 : H)).subset
    rintro _ ⟨t, rfl⟩
    obtain ⟨i, hi⟩ := linear_part (hf.comp (continuous_id.prodMk (continuous_const (y := t))))
    change f (x, t) - f (0, t) ∈ ({0, x} : Set H)
    specialize hi x
    cases i <;> simp_all only [Function.comp_apply, id_eq, Bool.false_eq_true, ↓reduceIte,
      mem_insert_iff, mem_singleton_iff, or_true, true_or]
  have he : g y = g 0 := by
    by_contra h
    exact (isPreconnected_range hg).infinite_of_nontrivial
      ⟨_, mem_range_self y, _, mem_range_self 0, h⟩ hfin
  change f (x, y) - f (0, 0) = (if a then x else 0) + (if b then y else 0)
  rw [← ha x, ← hb y]
  exact ((congrArg (· + (f (0, y) - f (0, 0))) he).symm.trans
    (sub_add_sub_cancel _ _ _)).symm

private theorem repeats {A : Type} [Finite A] (f : ℕ → A) : ∃ i j, i < j ∧ f i = f j := by
  by_contra! hn
  have hi : Injective f := by
    intro i j h
    exact le_antisymm (le_of_not_gt fun hj ↦ hn j i hj h.symm)
      (le_of_not_gt fun hj ↦ hn i j hj h)
  exact (inferInstance : Infinite ℕ).not_finite (Finite.of_injective f hi)

private theorem periodic : TorsionHomeomorphismGroup X := by
  constructor
  intro e
  let F (n : ℕ) := (e : X → X)^[n]
  have hc (n : ℕ) : Continuous (F n) := e.continuous.iterate n
  choose a ha using fun n ↦ affine_row (hc n).fst
  choose b hb using fun n ↦ affine_row (hc n).snd
  obtain ⟨i, j, hij, he⟩ := repeats fun n ↦ (a n, b n)
  have heq (x : X) : F j x - F j 0 = F i x - F i 0 := by
    apply Prod.ext
    · exact (ha j x).trans ((congrArg (fun u ↦ row u x) (Prod.mk.inj he).1).symm.trans
        (ha i x).symm)
    · exact (hb j x).trans ((congrArg (fun u ↦ row u x) (Prod.mk.inj he).2).symm.trans
        (hb i x).symm)
  let d := j - i
  let v := F j 0 - F i 0
  have hd (x : X) : F d x = x + v := by
    obtain ⟨y, rfl⟩ := e.surjective.iterate i x
    have h : F d (F i y) = F j y := by
      unfold F
      rw [← iterate_add_apply, Nat.sub_add_cancel hij.le]
    change F d (F i y) = F i y + v
    rw [h]
    have h' := eq_add_of_sub_eq (heq y)
    exact h'.trans (by unfold v; abel)
  have hv : v + v = 0 := Prod.ext (boolean _) (boolean _)
  refine ⟨d + d, by unfold d; omega, ?_⟩
  funext x
  rw [iterate_add_apply]
  change F d (F d x) = x
  rw [hd, hd, add_assoc, hv, add_zero]

private theorem not_sharp : ¬UniquelyHomogeneousSpace X := by
  intro hu
  have he : (Homeomorph.prodComm H H) = Homeomorph.refl X :=
    (hu.out 0 0).unique rfl rfl
  obtain ⟨a, b, hab⟩ := exists_pair_ne H
  exact hab (congrArg Prod.snd (DFunLike.congr_fun he (a, b)))

/-- A connected metric space with uncountably many symmetries, all periodic,
acting transitively with nontrivial point stabilisers. -/
public theorem op11502 : FrontierMined.HomeomorphismObstructionRowMUA11502 := by
  have : HomogeneousSpace X := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by
    change x + (y - x) = y
    abel⟩⟩
  exact ⟨X, inferInstance, inferInstance, fun _ ↦ uncountable_group
    (HomeoGroups.prod_countableHomeo_reflects (X := H) (Y := H)).1,
    periodic, not_sharp, HomeoGroups.homogeneous_openOrbits, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.VanMillPeriodicSquare
