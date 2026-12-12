/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Theorems.OmegaBounded

/-!
# A countably compact group with no countably tight dense subspace

For Arhangel'skii and Tkachenko's Open Problem 4.2.5, take an index set of size `2 ^ 𝔠`.
Consider Boolean functions on its countable subsets whose value depends only on intersection
with a fixed countable support, which may vary between functions. This gives an ω-bounded
group dense in the full Cantor cube.

On a countably tight dense subspace, evaluation at an arbitrary subset would have clopen
fibers. We encode every subset by a family of at most `𝔠` such clopens. Yet the
Hewitt–Marczewski–Pondiczery theorem bounds the number of clopens by `2 ^ 𝔠`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0654

open Set Function Topology Cardinal ArhangelskiiTkachenkoGroups1

/-- The Boolean group on two points. -/
local instance : Group Bool where
  mul := Bool.xor
  one := false
  inv := id
  mul_assoc := Bool.xor_assoc
  one_mul := Bool.false_xor
  mul_one := Bool.xor_false
  inv_mul_cancel := Bool.xor_self

/-- The index set of size `2 ^ 𝔠`. -/
private abbrev Index := ℝ → Bool

/-- Countable subsets, used both for inputs and for codes. -/
private abbrev Small (X : Type) := {s : Set X // s.Countable}

/-- The coordinates of the ambient cube. -/
private abbrev Input := Small Index

/-- Restriction to a countable support. -/
private def cut (A : Set Index) (S : Input) : Input :=
  ⟨A ∩ S.val, S.property.mono inter_subset_right⟩

/-- A function can only see the part of its input lying in `S`. -/
private def Supports (S : Input) (f : Input → Bool) : Prop :=
  ∀ A B : Input, A.val ∩ S.val = B.val ∩ S.val → f A = f B

/-- A larger support still works. -/
private theorem Supports.mono {S T : Input} {f : Input → Bool}
    (hf : Supports S f) (hST : S.val ⊆ T.val) : Supports T f := by
  intro A B he
  apply hf
  simpa only [inter_assoc, inter_eq_self_of_subset_right hST] using
    congrArg (· ∩ S.val) he

/-- The subgroup of functions with some countable support. -/
private def group : Subgroup (Input → Bool) where
  carrier := {f | ∃ S, Supports S f}
  one_mem' := ⟨⟨∅, countable_empty⟩, fun _ _ _ ↦ rfl⟩
  mul_mem' := by
    rintro f g ⟨S, hS⟩ ⟨T, hT⟩
    let R : Input := ⟨S.val ∪ T.val, S.property.union T.property⟩
    refine ⟨R, fun A B he ↦ ?_⟩
    exact congrArg₂ (· * ·) (hS.mono (T := R) subset_union_left A B he)
      (hT.mono (T := R) subset_union_right A B he)
  inv_mem' := by
    rintro f ⟨S, hS⟩
    exact ⟨S, fun A B he ↦ congrArg Inv.inv (hS A B he)⟩

/-- A chosen countable support. -/
private noncomputable def supp (f : group) : Input := Classical.choose f.property

/-- The chosen support works. -/
private theorem supp_spec (f : group) : Supports (supp f) f.val :=
  Classical.choose_spec f.property

/-- Any countable family has a common support containing the chosen supports. -/
private theorem common_support {C : Set group} (hc : C.Countable) :
    ∃ S : Input, ∀ f ∈ C, (supp f).val ⊆ S.val := by
  refine ⟨⟨⋃ f ∈ C, (supp f).val, hc.biUnion fun f _ ↦ (supp f).property⟩, ?_⟩
  exact fun f hf x hx ↦ mem_iUnion₂.mpr ⟨f, hf, hx⟩

/-- Functions supported on a fixed set form a closed subspace of the cube. -/
private theorem closed_supported (S : Input) :
    IsClosed {f : Input → Bool | Supports S f} := by
  simp only [Supports, ofPred_forall]
  exact isClosed_iInter fun A ↦ isClosed_iInter fun B ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply A) (continuous_apply B)

/-- The group is ω-bounded since each countable family has a common support. -/
private theorem compact_closure (C : Set group) (hc : C.Countable) : IsCompact (closure C) := by
  obtain ⟨S, hS⟩ := common_support hc
  let K := {f : Input → Bool | Supports S f}
  let i : group → Input → Bool := Subtype.val
  have hr : K ⊆ range i := fun f hf ↦ ⟨⟨f, S, hf⟩, rfl⟩
  have hk : IsCompact (i ⁻¹' K) := by
    rw [(show IsEmbedding i from IsEmbedding.subtypeVal).isCompact_iff,
      image_preimage_eq_of_subset hr]
    exact (closed_supported S).isCompact
  exact hk.of_isClosed_subset isClosed_closure (closure_minimal
    (fun f hf ↦ (supp_spec f).mono (hS f hf)) ((closed_supported S).preimage continuous_subtypeVal))

/-- The group is dense since finitely many coordinates involve only countably many indices. -/
private theorem dense_group : DenseRange (Subtype.val : group → Input → Bool) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨f, hf⟩
  obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f hf
  let S : Input := ⟨⋃ A ∈ I, A.val, I.countable_toSet.biUnion fun A _ ↦ A.property⟩
  let g : Input → Bool := fun A ↦ f (cut A.val S)
  have hg : Supports S g := fun A B he ↦ congrArg f (Subtype.ext he : cut A.val S = cut B.val S)
  refine ⟨g, hsub ?_, ⟨⟨g, S, hg⟩, rfl⟩⟩
  intro A hA
  have hAS : A.val ⊆ S.val := subset_biUnion_of_mem hA
  have he : cut A.val S = A := Subtype.ext (inter_eq_self_of_subset_left hAS)
  simpa only [g, he] using (ht A hA).2

/-- Evaluate at a possibly uncountable subset using a chosen countable support. -/
private noncomputable def ev (B : Set Index) (f : group) : Bool :=
  f.val (cut B (supp f))

/-- Evaluation can equivalently use any larger support. -/
private theorem ev_eq (B : Set Index) (f : group) (S : Input) (hS : (supp f).val ⊆ S.val) :
    ev B f = f.val (cut B S) := by
  apply supp_spec f
  simp only [cut, inter_assoc, inter_self, inter_eq_self_of_subset_right hS]

/-- Evaluation on a countable set is just the original coordinate. -/
private theorem ev_input (A : Input) (f : group) : ev A.val f = f.val A := by
  apply supp_spec f
  simp only [cut, inter_assoc, inter_self]

/-- Countable tightness makes each fiber closed. A closure witness, including its limit
point, has one common support on which the evaluation agrees with a projection. -/
private theorem closed_fiber {D : Set group} [CountablyTightSpace D] (B : Set Index) (b : Bool) :
    IsClosed {x : D | ev B x.val = b} := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨C, hsub, hc, hxc⟩ := CountablyTightSpace.out _ _ hx
  obtain ⟨S, hS⟩ := common_support ((hc.insert x).image Subtype.val)
  have hproj (y : D) (hy : y ∈ insert x C) :
      ev B y.val = y.val.val (cut B S) := ev_eq B y.val S (hS _ (mem_image_of_mem _ hy))
  have hclosed : IsClosed {y : D | y.val.val (cut B S) = b} :=
    isClosed_eq ((continuous_apply _).comp
      (continuous_subtypeVal.comp continuous_subtypeVal)) continuous_const
  change ev B x.val = b
  rw [hproj x (mem_insert _ _)]
  exact closure_minimal (fun y hy ↦ (hproj y (mem_insert_of_mem _ hy)).symm.trans (hsub hy))
    hclosed hxc

/-- Both fibers are closed, so the true fiber is clopen. -/
private noncomputable def fiber {D : Set group} [CountablyTightSpace D] (B : Set Index) :
    {s : Set D // IsClopen s} := by
  refine ⟨{x | ev B x.val = true}, closed_fiber B true, isClosed_compl_iff.mp ?_⟩
  simpa only [compl_ofPred, Bool.not_eq_true] using (closed_fiber (D := D) B false)

/-- The cardinality of the index set. -/
private theorem mk_index : #Index = 2 ^ 𝔠 := by
  simp only [Index, mk_arrow, lift_id, mk_real, mk_bool]

/-- Bound the number of possible countable inputs. -/
private theorem mk_small (X : Type) : #(Small X) ≤ max #X ℵ₀ ^ ℵ₀ :=
  (mk_subtype_le_of_subset fun _ hs ↦ mk_le_aleph0_iff.mpr hs.to_subtype).trans
    (mk_bounded_set_le X ℵ₀)

/-- The ambient Cantor cube has a dense set of cardinality at most the continuum. -/
private theorem small_dense :
    ∃ E : Set (Input → Bool), Dense E ∧ #E ≤ 𝔠 := by
  have hI : #Input ≤ 2 ^ 𝔠 := by
    refine (mk_small Index).trans ?_
    rw [mk_index, max_eq_left (aleph0_le_continuum.trans (cantor 𝔠).le),
      ← power_mul, continuum_mul_aleph0]
  let e : Cardinals.CantorCube (#Input) ≃ₜ (Input → Bool) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) outMkEquiv
  rw [← Cardinals.density_le_iff aleph0_le_continuum, ← Cardinals.density_homeomorph e]
  exact Cardinals.CantorCube.density_le_of_le_two_pow aleph0_le_continuum hI

/-- In a space with two dense subspaces, clopens of one can be encoded by arbitrary
subsets of the other. Use an ambient open set and intersect it with the second subspace. -/
private theorem clopen_bound {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {i : X → Y} (hi : IsInducing i) (hd : DenseRange i) {E : Set Y} (he : Dense E) :
    #{s : Set X // IsClopen s} ≤ #(Set E) := by
  have repr (s : {s : Set X // IsClopen s}) :
      ∃ A : Set E, s.val = i ⁻¹' closure (Subtype.val '' A) := by
    obtain ⟨U, hU, hu⟩ := hi.isOpen_iff.mp s.property.isOpen
    refine ⟨Subtype.val ⁻¹' U, ?_⟩
    rw [image_preimage_eq_inter_range, Subtype.range_coe]
    have hUE : closure (U ∩ E) = closure U :=
      Subset.antisymm (closure_mono inter_subset_left)
        (closure_minimal (he.open_subset_closure_inter hU) isClosed_closure)
    have hUi : closure (U ∩ range i) = closure U :=
      Subset.antisymm (closure_mono inter_subset_left)
        (closure_minimal (hd.open_subset_closure_inter hU) isClosed_closure)
    have heq := hi.closure_eq_preimage_closure_image s.val
    rw [s.property.isClosed.closure_eq, ← hu, image_preimage_eq_inter_range, hUi, hu] at heq
    exact hUE.symm ▸ heq
  choose A hA using repr
  exact mk_le_of_injective (f := A) fun x y h ↦ Subtype.ext <| by rw [hA x, hA y, h]

/-- A color records countably many tested coordinates and their Boolean values. -/
private abbrev Color := Small (ℝ × Bool)

/-- There are at most continuum many colors. -/
private theorem mk_color : #Color ≤ 𝔠 := by
  refine (mk_small (ℝ × Bool)).trans ?_
  have htwo : (2 : Cardinal.{0}) ≤ 𝔠 := (nat_lt_continuum 2).le.trans' (by simp)
  simp only [mk_prod, lift_id, mk_real, mk_bool]
  exact (power_le_power_right (max_le
    (Cardinal.mul_le_of_le aleph0_le_continuum le_rfl htwo) aleph0_le_continuum)).trans_eq
      continuum_power_aleph0

/-- Give each index a color distinguishing it from every other member of its assigned
countable set. For each such member choose one real argument on which the two differ. -/
private theorem color_supports (S : Index → Input) :
    ∃ χ : Index → Color, ∀ a b, b ∈ (S a).val → χ b = χ a → b = a := by
  have test (a : Index) (b : (S a).val) : ∃ r : ℝ, b.val ≠ a → b.val r ≠ a r := by
    by_cases h : b.val = a
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    · obtain ⟨r, hr⟩ := Function.ne_iff.mp h
      exact ⟨r, fun _ ↦ hr⟩
  choose r hr using test
  let F (a : Index) (b : (S a).val) := (r a b, a (r a b))
  let χ (a : Index) : Color := ⟨range (F a), by
    have : Countable (S a).val := (S a).property.to_subtype
    exact countable_range _⟩
  refine ⟨χ, ?_⟩
  intro a b hb he
  let z : (S a).val := ⟨b, hb⟩
  have hm : F a z ∈ (χ b).val := by rw [he]; exact mem_range_self _
  obtain ⟨w, hw⟩ := hm
  have h₁ : r b w = r a z := congrArg Prod.fst hw
  have h₂ : b (r b w) = a (r a z) := congrArg Prod.snd hw
  rw [h₁] at h₂
  exact by_contra fun hn ↦ hr a z hn h₂

/-- The empty input. -/
private def emptyInput : Input := ⟨∅, countable_empty⟩

/-- A one-element input. -/
private def single (a : Index) : Input := ⟨{a}, countable_singleton a⟩

/-- View a subspace point as a point of the ambient cube. -/
private def point {D : Set group} (d : D) : Input → Bool := d.val.val

/-- A dense subspace distinguishes the empty input from each one-element input. -/
private theorem distinguish {D : Set group} (hd : DenseRange (point (D := D))) (a : Index) :
    ∃ d : D, point d emptyInput = false ∧ point d (single a) = true := by
  classical
  let U : Set (Input → Bool) := {f | f emptyInput = false} ∩ {f | f (single a) = true}
  have ho (x : Input) (b : Bool) : IsOpen {f : Input → Bool | f x = b} :=
    (isOpen_discrete {b}).preimage (show Continuous (fun f : Input → Bool ↦ f x) from
      continuous_apply x)
  have hu : IsOpen U := (ho emptyInput false).inter (ho (single a) true)
  exact hd.exists_mem_open hu ⟨fun x ↦ decide (a ∈ x.val), by simp [U, emptyInput, single]⟩

/-- Record one clopen per color. At the point distinguishing an index from the empty
input, only that index can occur in the support with its color. Hence its membership
can be read off from the record. -/
private theorem many_clopens {D : Set group} [CountablyTightSpace D]
    (hd : DenseRange (point (D := D))) :
    #(Set Index) ≤ #(Color → {s : Set D // IsClopen s}) := by
  choose d hfalse htrue using distinguish hd
  obtain ⟨χ, hχ⟩ := color_supports fun a ↦ supp (d a).val
  let part (B : Set Index) (c : Color) := {b | b ∈ B ∧ χ b = c}
  let code (B : Set Index) (c : Color) := fiber (D := D) (part B c)
  have read (a : Index) (B : Set Index) : d a ∈ (code B (χ a)).val ↔ a ∈ B := by
    let f := (d a).val
    change ev (part B (χ a)) f = true ↔ _
    by_cases ha : a ∈ B
    · have he : cut (part B (χ a)) (supp f) = cut (single a).val (supp f) := by
        apply Subtype.ext
        ext b
        change (b ∈ B ∧ χ b = χ a) ∧ b ∈ (supp f).val ↔ b = a ∧ b ∈ (supp f).val
        exact ⟨fun h ↦ ⟨hχ a b h.2 h.1.2, h.2⟩, by rintro ⟨rfl, hb⟩; exact ⟨⟨ha, rfl⟩, hb⟩⟩
      have he' : ev (part B (χ a)) f = ev (single a).val f := congrArg f.val he
      rw [he', ev_input]
      exact iff_of_true (htrue a) ha
    · have he : cut (part B (χ a)) (supp f) = cut emptyInput.val (supp f) := by
        apply Subtype.ext
        ext b
        change (b ∈ B ∧ χ b = χ a) ∧ b ∈ (supp f).val ↔ b ∈ (∅ : Set Index) ∧ _
        refine ⟨fun h ↦ (ha ?_).elim, fun h ↦ (notMem_empty b h.1).elim⟩
        exact (hχ a b h.2 h.1.2) ▸ h.1.1
      have he' : ev (part B (χ a)) f = ev emptyInput.val f := congrArg f.val he
      rw [he', ev_input]
      exact iff_of_false (fun h ↦ Bool.false_ne_true ((hfalse a).symm.trans h)) ha
  apply mk_le_of_injective (f := code)
  intro B C he
  ext a
  rw [← read a B, ← read a C, he]

/-- **TBE-OP-0654.** There is an ω-bounded Hausdorff group with no countably tight
dense subspace, giving a negative answer even for countably compact groups. -/
public theorem disproved : ¬ At425CountablyCompactGroupDenseCountablyTightSubspace := by
  intro hall
  obtain ⟨D, hd, ht⟩ := hall group inferInstance inferInstance
    (countablyCompactSpace_of_omegaBounded compact_closure)
  have hr : DenseRange (point (D := D)) :=
    dense_group.comp hd.denseRange_subtypeVal continuous_subtypeVal
  have hi : IsInducing (point (D := D)) := IsInducing.subtypeVal.comp IsInducing.subtypeVal
  obtain ⟨E, he, hE⟩ := small_dense
  have hub : #{s : Set D // IsClopen s} ≤ 2 ^ 𝔠 := by
    refine (clopen_bound hi hr he).trans ?_
    rw [mk_set]
    exact power_le_power_left (by simp) hE
  apply (cantor (#Index)).not_ge
  rw [← mk_set]
  refine (many_clopens hr).trans ?_
  rw [mk_index]
  simp only [mk_arrow, lift_id]
  calc
    _ ≤ (2 ^ 𝔠) ^ #Color := power_le_power_right hub
    _ ≤ (2 ^ 𝔠) ^ 𝔠 := power_le_power_left (continuum_pos.trans (cantor 𝔠)).ne' mk_color
    _ = 2 ^ 𝔠 := by rw [← power_mul, continuum_mul_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp0654
