/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedSelection.Marks

/-!
# Choosing points while preserving the diagonal tests

The single point test uses ordinary open subsets after fixing finitely many
rows. For the pair test we use a Baire space of countable codes, permitting
either point to carry a given mark. Every old diagonal meets the new points
while retaining all its finite requests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedSelection

@[expose] public noncomputable section

/-- Each test specifies either an open patch of a finite row restriction,
or two finite assignments. -/
abbrev Test :=
  (Σ s : Finset ℕ, (s → Letter) × countableBasis Plane) ⊕
  (Σ s : Finset ℕ, (s → Letter) × (s → Letter))

private instance : Countable (countableBasis Plane) :=
  (countable_countableBasis _).to_subtype

instance : Countable Test := by unfold Test; infer_instance

/-- Extend a finite assignment by a fixed default row. -/
def fill (s : Finset ℕ) (a : s → Letter) (i : ℕ) : Letter :=
  if hi : i ∈ s then a ⟨i, hi⟩ else tag 0 (fun _ ↦ 0)

/-- The requirement on one term of the diagonal. -/
def Pass : Test → Set Plane → Prop
  | .inl ⟨s, a, U⟩, C => U.val.Nonempty → ∃ V ⊆ U.val, IsOpen V ∧ V.Nonempty ∧
      ∀ x ∈ V, mask s (fill s a) x ∈ C
  | .inr ⟨s, a, b⟩, C => PairTest s (fill s a) (fill s b) C

theorem Stable.passes {C : ℕ → Set Plane} (h : Stable C) (t : Test) :
    ∀ᶠ m in atTop, Pass t (C m) := by
  rcases t with ⟨s, a, U⟩ | ⟨s, a, b⟩
  · by_cases hu : U.val.Nonempty
    · obtain ⟨V, hs, hv, hn, hw⟩ := h s (fill s a) _ ((isBasis_countableBasis _).isOpen
        U.property) hu
      exact hw.mono fun _ hm _ ↦ ⟨V, hs, hv, hn, hm⟩
    exact .of_forall fun _ hn ↦ (hu hn).elim
  exact h.pair _ _ _

/-- If stabilization fails, one can adjoin a point missed infinitely often. -/
theorem Stage.reject (p : Stage Pass) (C : ℕ → Set Plane)
    (hc : ∀ m, IsClosed (C m)) (h : ¬ Stable C) :
    ∃ q ≥ p, ∃ x ∈ q.pts, ¬∀ᶠ m in atTop, x ∈ C m := by
  unfold Stable at h
  push Not at h
  obtain ⟨s, a, U, hu, hne, bad⟩ := h
  have : BaireSpace U := hu.baireSpace
  have : Nonempty U := hne.to_subtype
  let f (x : U) := mask s a x.val
  have hf : Continuous f := (continuous_mask _ _).comp continuous_subtypeVal
  let W (n : ℕ) := ⋃ m ≥ n, f ⁻¹' (C m)ᶜ
  have ho (n) : IsOpen (W n) := isOpen_iUnion fun m ↦
    isOpen_iUnion fun _ ↦ (hc m).isOpen_compl.preimage hf
  have hd (n) : Dense (W n) := by
    refine dense_iff_inter_open.mpr fun V hv vn ↦ ?_
    have hb := bad (Subtype.val '' V) (image_subset_iff.mpr fun x _ ↦ x.property)
      (hu.isOpenMap_subtypeVal V hv) (vn.image _)
    by_contra hh
    apply hb
    refine (eventually_ge_atTop n).mono fun m hm hbad ↦ ?_
    obtain ⟨_, ⟨z, hz, rfl⟩, hn⟩ := hbad
    exact hh ⟨z, hz, mem_iUnion₂.mpr ⟨m, hm, hn⟩⟩
  have probe (V : Set U) (hv : IsOpen V) (vn : V.Nonempty) :
      ∃ t, ∀ C, Pass t C → ∃ y ∈ V, y ∈ interior {z | f z ∈ C ∧ f z ∈ C} := by
    obtain ⟨x, hx⟩ := vn
    obtain ⟨A, hA, hxA, hAV⟩ := (isBasis_countableBasis Plane).exists_subset_of_mem_open
      (mem_image_of_mem Subtype.val hx) (hu.isOpenMap_subtypeVal V hv)
    refine ⟨.inl ⟨s, fun i ↦ a i.val, A, hA⟩, fun C hC ↦ ?_⟩
    obtain ⟨B, hBA, hb, ⟨y, hy⟩, hsub⟩ := hC ⟨_, hxA⟩
    obtain ⟨z, hz, rfl⟩ := hAV (hBA hy)
    refine ⟨z, hz, mem_interior_iff_mem_nhds.mpr
      (mem_of_superset ((hb.preimage continuous_subtypeVal).mem_nhds hy) ?_)⟩
    intro w hw
    have he : mask s (fill s (fun i ↦ a i.val)) w.val = f w := by
      funext i
      by_cases hi : i ∈ s <;> simp [f, mask, fill, hi]
    exact ⟨he ▸ hsub _ hw, he ▸ hsub _ hw⟩
  obtain ⟨q, hq, x, hx, hx', -⟩ := p.adjoin f f probe W ho hd
  refine ⟨q, hq, _, hx', fun he ↦ ?_⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp he
  obtain ⟨m, hm, hmiss⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
  exact hmiss (hn m hm)

private abbrev Options (m : ℕ) :=
  {p : Letter × Letter // p.1.1 = m ∨ p.2.1 = m}

private theorem enum (m : ℕ) : ∃ e : ℕ → Options m, Function.Surjective e := by
  have : Nonempty (Options m) :=
    ⟨⟨(tag m (fun _ ↦ 0), tag m (fun _ ↦ 0)), .inl rfl⟩⟩
  exact exists_surjective_nat _

private def value (d : ℕ → ℕ → Letter) (x : ℕ → ℕ) : Plane := fun i ↦ read (d i (x i))

private theorem near {C : Set Plane} {a : ℕ → Letter} (ht : Trapped C a)
    {d : ℕ → ℕ → Letter} {x : ℕ → ℕ} (he : ∀ i, d i (x i) = a i) :
    ∀ᶠ y in 𝓝 x, value d y ∈ C := by
  obtain ⟨s, hs⟩ := ht
  have h (i : ℕ) : ∀ᶠ y in 𝓝 x, y i = x i :=
    (continuous_apply i).continuousAt (isOpen_discrete {x i} |>.mem_nhds (mem_singleton _))
  refine ((eventually_all_finite s.finite_toSet).mpr fun i _ ↦ h i).mono fun y hy ↦ ?_
  have he' : mask s a (value d y) = value d y := by
    funext i
    by_cases hi : i ∈ s
    · simp [mask, hi, value, hy i hi, he]
    simp [mask, hi]
  exact he' ▸ hs (value d y)

/-- The two points carry between them every prescribed mark. -/
def Carry (g : ℕ → ℕ) (a b : Plane) : Prop :=
  ∀ i, (∀ j ≥ g i, a i j = g i) ∨ (∀ j ≥ g i, b i j = g i)

private theorem carries {m : ℕ} {a : Letter} (h : a.1 = m) :
    ∀ j ≥ m, read a j = m := by
  intro j hj
  simp [read, h, hj.not_gt]

/-- Adjoin a pair that carries an arbitrary prescription. -/
theorem Stage.encode (p : Stage Pass) (g : ℕ → ℕ) :
    ∃ q ≥ p, ∃ a ∈ q.pts, ∃ b ∈ q.pts, Carry g a b := by
  choose e he using fun i ↦ enum (g i)
  let d (i j : ℕ) := (e i j).val.1
  let r (i j : ℕ) := (e i j).val.2
  have probe (U : Set (ℕ → ℕ)) (hu : IsOpen U) (hn : U.Nonempty) :
      ∃ t, ∀ C, Pass t C → ∃ y ∈ U, y ∈ interior {z | value d z ∈ C ∧ value r z ∈ C} := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨_, ⟨z, N, rfl⟩, hxz, hz⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open hx hu
    let s := Finset.range N
    let l (i : s) := d i (x i)
    let v (i : s) := r i (x i)
    refine ⟨.inr ⟨s, l, v⟩, fun C hC ↦ ?_⟩
    obtain ⟨a, b, hab, hm, ha, hb⟩ := hC g
    have aux (i) : ∃ j, (i ∈ s → j = x i) ∧ d i j = a i ∧ r i j = b i := by
      by_cases hi : i ∈ s
      · obtain ⟨ha', hb'⟩ := hab i hi
        exact ⟨x i, fun _ ↦ rfl, by simpa [fill, hi, l] using ha'.symm,
          by simpa [fill, hi, v] using hb'.symm⟩
      obtain ⟨j, hj⟩ := he i ⟨(a i, b i), hm i hi⟩
      exact ⟨j, fun h ↦ (hi h).elim, congrArg (fun v ↦ v.val.1) hj,
        congrArg (fun v ↦ v.val.2) hj⟩
    choose y hy hyd hyr using aux
    exact ⟨y, hz (PiNat.mem_cylinder_iff.mpr fun i hi ↦
      (hy i (Finset.mem_range.mpr hi)).trans (PiNat.mem_cylinder_iff.mp hxz i hi)),
      mem_interior_iff_mem_nhds.mpr ((near ha hyd).and (near hb hyr))⟩
  obtain ⟨q, hq, x, -, ha, hb⟩ := p.adjoin _ _ probe (fun _ ↦ univ)
    (fun _ ↦ isOpen_univ) (fun _ ↦ dense_univ)
  exact ⟨q, hq, _, ha, _, hb, fun i ↦ (e i (x i)).property.imp carries carries⟩

end

end TopologyByExample.OpenProblems.Resolved.ClosedSelection
