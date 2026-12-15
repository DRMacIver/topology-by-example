/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanGrid
import all TopologyByExample.Spaces.KannanGrid
import all TopologyByExample.Spaces.KannanPropagation
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Factorial.Basic

/-!
# A grid with countably many self-maps and discontinuous compact-open inversion

Use the open sets of the Kannan grid stable under all sufficiently late horizontal
translations by factorials as a basis for a coarser topology. Residue classes of
the horizontal coordinate remain visible, so rigidity of the copies persists.
The translations converge to the identity in the compact-open topology, while
their inverses move a fixed point outside a given neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ForwardGrid

open KannanGrid Kannan.Space

/-- Horizontal translation on the original grid. -/
def move (d : ℤ) := act 1 (d, 0)

private theorem motion (d : ℤ) (a : Index) (x : Base) :
    move d (chart a x) = chart (a.1 + d, a.2) x := by
  simp [move, act_chart, affine]

private theorem commute (d e : ℤ) (z : Space) : move d (move e z) = move e (move d z) := by
  rw [← chart_self z, motion, motion, motion, motion, add_right_comm]

/-- Distances used to impose forward stability. -/
def step (n : ℕ) : ℤ := n.factorial

/-- A basic set is originally open and eventually stable under the forward shifts. -/
def Basic (V : Set Space) : Prop :=
  IsOpen V ∧ ∀ᶠ n in atTop, MapsTo (move (step n)) V V

/-- The grid with its forward topology. -/
def Forward := Space

/-- Identify the two underlying sets. -/
def point : Space ≃ Forward := Equiv.refl _

instance : Countable Forward := point.symm.injective.countable

instance : Nontrivial Forward := point.injective.nontrivial

instance : TopologicalSpace Forward where
  IsOpen U := ∀ z, point z ∈ U → ∃ V, Basic V ∧ z ∈ V ∧ ∀ w ∈ V, point w ∈ U
  isOpen_univ := fun _ _ ↦
    ⟨univ, ⟨isOpen_univ, Eventually.of_forall fun _ _ _ ↦ trivial⟩, trivial, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv z hz := by
    obtain ⟨A, ⟨ha, ha'⟩, hza, hA⟩ := hu z hz.1
    obtain ⟨B, ⟨hb, hb'⟩, hzb, hB⟩ := hv z hz.2
    refine ⟨A ∩ B, ⟨ha.inter hb, ?_⟩, ⟨hza, hzb⟩, fun w hw ↦ ⟨hA w hw.1, hB w hw.2⟩⟩
    filter_upwards [ha', hb'] with n hna hnb
    exact fun w hw ↦ ⟨hna hw.1, hnb hw.2⟩
  isOpen_sUnion S hs z hz := by
    obtain ⟨U, hu, hz⟩ := hz
    obtain ⟨V, hv, hzv, hV⟩ := hs U hu z hz
    exact ⟨V, hv, hzv, fun w hw ↦ mem_sUnion_of_mem (hV w hw) hu⟩

private theorem basis {U : Set Forward} :
    IsOpen U ↔ ∀ z, point z ∈ U → ∃ V, Basic V ∧ z ∈ V ∧ ∀ w ∈ V, point w ∈ U := Iff.rfl

private theorem basic_open {V : Set Space} (h : Basic V) : IsOpen (point.symm ⁻¹' V) :=
  basis.mpr fun _ hz ↦ ⟨V, h, hz, fun _ h ↦ h⟩

private theorem point_cont : Continuous point := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  obtain ⟨V, hv, hzv, hV⟩ := basis.mp hu z hz
  exact ⟨V, fun w hw ↦ hV w hw, hv.1, hzv⟩

private theorem project : Continuous (Space.base ∘ point.symm) :=
  continuous_def.mpr fun _ hu ↦
    basic_open ⟨hu.preimage proj, Eventually.of_forall fun _ _ h ↦ h⟩

private def res (k : ℕ) (a : Index) : Index := (a.1 % (↑(k + 1) : ℤ), a.2)

private theorem distinguish {a b : Index} (h : ∀ k, res k a = res k b) : a = b := by
  have hs := congrArg Prod.snd (h 0)
  refine Prod.ext ?_ hs
  let k := (b.1 - a.1).natAbs
  have e : a.1 ≡ b.1 [ZMOD ↑(k + 1)] := congrArg Prod.fst (h k)
  exact (sub_eq_zero.mp (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs e.dvd (by omega))).symm

private theorem stable (k n : ℕ) (h : k + 1 ≤ n) (t : Base) (a : Index) :
    res k (canon t (a.1 + step n, a.2)) = res k (canon t a) := by
  have hd : (↑(k + 1) : ℤ) ∣ step n := by
    unfold step
    exact_mod_cast Nat.dvd_factorial (by omega) h
  have e (i : ℤ) : (i + step n) % (↑(k + 1) : ℤ) = i % (↑(k + 1) : ℤ) := by
    rw [Int.add_emod, Int.emod_eq_zero_of_dvd hd, add_zero, Int.emod_emod]
  unfold canon
  split_ifs <;> simp only [res, e, add_right_comm a.1 (step n) a.2]

private def test (t : Base) (k : ℕ) (P : Index → Prop) : Set Space :=
  {z | z.base ∉ marks \ {t} ∧ P (res k (canon t z.label))}

private theorem test_open (t : Base) (k : ℕ) (P : Index → Prop) :
    IsOpen (point.symm ⁻¹' test t k P) := by
  apply basic_open
  constructor
  · refine isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨window t (canon t z.label), ?_, window_open _ _, hz.1, rfl⟩
    intro w hw
    exact ⟨hw.1, by rw [hw.2]; exact hz.2⟩
  filter_upwards [eventually_ge_atTop (k + 1)] with n hn
  intro z hz
  refine ⟨hz.1, ?_⟩
  change P (res k (canon t (canon z.base (affine 1 (step n, 0) z.label))))
  have he (a : Index) : canon t (canon z.base a) = canon t a := by
    by_cases h : z.base = t
    · rw [h, idem]
    rw [free (fun hm ↦ hz.1 ⟨hm, h⟩)]
  rw [he]
  simpa only [affine, mul_one, add_zero, stable k n hn] using hz.2

private theorem propagate (M : Set Base) (hM : M ⊆ marks) (c : Base → Index)
    (ho : ∀ P : Index → Prop, IsOpen {x | x ∉ M ∧ P (c x)})
    (x : Base) (hx : x ∉ M) : c x = c top := by
  let U : Set Base := {y | y ∉ M ∧ c y = c x}
  have hu : IsOpen U := ho (· = c x)
  have hcl {z : Base} (hz : z ∉ M) (hc : z ∈ closure U) : c z = c x := by
    by_contra hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (ho (· ≠ c x)) ⟨hz, hn⟩
    exact hw.2 hw'.2
  obtain ⟨i, _, hi⟩ := Kannan.odd_meets hu ⟨x, hx, rfl⟩
  have hr : ∀ j, ∃ y, pt j y ∈ U := by
    refine Kannan.all_layers hu hi ?_
    intro k hk hne l hl
    have ht : Kannan.TreeOpen k (pt k ⁻¹' U) :=
      fun _ hm ↦ (Kannan.open_iff.mp hu).tree _ _ hm
    obtain ⟨y, hy, hc⟩ := Kannan.hit_even hk hl ht hne (pt l [])
    have hy' : y ≠ [] := fun e ↦ hy (congrArg (pt l) e)
    have hn : pt l y ∉ M := fun hm ↦ (show pt l y ∉ marks by simp [marks, hy']) (hM hm)
    exact ⟨y, hn, hcl hn (closure_mono (image_preimage_subset _ _) hc)⟩
  exact (hcl (fun hm ↦ (show top ∉ marks by simp [marks]) (hM hm)) (Kannan.ends hr).1).symm

private theorem lift_continuous (f : Base → Forward) (hf : Continuous f) :
    Continuous (point.symm ∘ f) := by
  let g := point.symm ∘ f
  have ho (t : Base) (k : ℕ) (P : Index → Prop) :
      IsOpen {x | (g x).base ∉ marks \ {t} ∧ P (res k (canon t (g x).label))} :=
    (test_open t k P).preimage hf
  change Continuous g
  rcases Kannan.rigid _ (project.comp hf) with he | ⟨t, ht⟩
  · have h (x) : (g x).base = x := congrFun he x
    have eq : g = chart (g top).label := by
      funext t
      refine Space.ext (h t) (distinguish fun k ↦ ?_)
      have e := propagate (marks \ {t}) sdiff_subset (fun x ↦ res k (canon t (g x).label))
        (fun P ↦ by simpa only [h] using ho t k P) t (by simp)
      have ht := (g t).fixed
      rw [h] at ht
      rw [ht] at e
      exact e
    exact eq.symm ▸ cont _
  have h (x) : (g x).base = t := ht x
  have eq : g = fun _ ↦ g top := by
    funext x
    refine Space.ext ((h x).trans (h top).symm) (distinguish fun k ↦ ?_)
    have hh (y) : canon t (g y).label = (g y).label := by
      have hy := (g y).fixed
      rwa [h] at hy
    exact propagate ∅ (empty_subset _) (fun y ↦ res k (g y).label)
      (fun P ↦ by simpa [h, hh] using ho t k P) x (by simp)
  exact eq.symm ▸ continuous_const

/-- Passing to the coarser topology adds no continuous self-maps. -/
theorem original (f : C(Forward, Forward)) : Continuous (point.symm ∘ f ∘ point) :=
  along fun a ↦ lift_continuous _ (f.continuous.comp (point_cont.comp (cont a)))

/-- The old countable list of continuous self-maps still suffices. -/
theorem countableMaps : CountableEndomorphisms Forward := by
  have := KannanGrid.countableMaps.out
  let liftMap (f : C(Forward, Forward)) : C(Space, Space) := ⟨_, original f⟩
  refine ⟨Function.Injective.countable (f := liftMap) fun f g he ↦ ContinuousMap.ext fun x ↦ ?_⟩
  exact point.symm.injective (DFunLike.congr_fun he (point.symm x))

/-- Translation is continuous for the forward topology. -/
theorem move_cont (d : ℤ) : Continuous (point ∘ move d ∘ point.symm) := by
  refine continuous_def.mpr fun U hu ↦ basis.mpr fun z hz ↦ ?_
  obtain ⟨V, ⟨hv, hv'⟩, hzv, hV⟩ := basis.mp hu (move d z) hz
  refine ⟨move d ⁻¹' V, ⟨hv.preimage (act_continuous _ _), ?_⟩, hzv, fun w hw ↦ hV _ hw⟩
  filter_upwards [hv'] with n hn
  intro w hw
  exact mem_preimage.mpr (by rw [commute]; exact hn hw)

/-- Any horizontal translation is still a homeomorphism. -/
def translate (d : ℤ) : Forward ≃ₜ Forward where
  toFun := point ∘ move d ∘ point.symm
  invFun := point ∘ move (-d) ∘ point.symm
  left_inv := fun z ↦ congrArg point (shift_cancel d (point.symm z))
  right_inv := fun z ↦ by
    have h := shift_cancel (-d) (point.symm z)
    rw [neg_neg] at h
    exact congrArg point h
  continuous_toFun := move_cont _
  continuous_invFun := move_cont _

instance : T2Space Forward := by
  constructor
  intro z w h
  let x := point.symm z
  let y := point.symm w
  by_cases e : x.base = y.base
  · have hn : x.label ≠ y.label := fun he ↦ h (point.symm.injective (Space.ext e he))
    obtain ⟨k, hk⟩ := not_forall.mp (mt distinguish hn)
    let a := res k x.label
    refine ⟨_, _, test_open x.base k (· = a), test_open x.base k (· ≠ a), ?_, ?_,
      disjoint_left.mpr fun _ h1 h2 ↦ h2.2 h1.2⟩
    · change x ∈ test x.base k (· = a)
      simp [test, x.fixed, a]
    change y ∈ test x.base k (· ≠ a)
    rw [e]
    exact ⟨by simp, by rw [y.fixed]; exact Ne.symm hk⟩
  obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation e
  exact ⟨_, _, hu.preimage project, hv.preimage project, hz, hw, hd.preimage _⟩

/-- The factorial translations converge to the identity, uniformly in the sense
of compact-open tests. -/
theorem forward_limit :
    let : TopologicalSpace (Forward ≃ₜ Forward) := compactOpenHomeoTopology Forward
    Tendsto (fun n ↦ translate (step n)) atTop (𝓝 (_root_.Homeomorph.refl Forward)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  choose V hv hz hvu using fun z : K ↦ basis.mp hu (point.symm z.val) (hmap z.property)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun z ↦ point.symm ⁻¹' V z)
    (fun z ↦ basic_open (hv z)) (fun z h ↦ mem_iUnion.mpr ⟨⟨z, h⟩, hz _⟩)
  have he : ∀ᶠ n in atTop, ∀ z ∈ s, MapsTo (move (step n)) (V z) (V z) :=
    (eventually_all_finite s.finite_toSet).mpr fun z _ ↦ (hv z).2
  filter_upwards [he] with n hn
  intro w hw
  obtain ⟨z, hzs, hwz⟩ := mem_iUnion₂.mp (hs hw)
  exact hvu z _ (hn z hzs hwz)

private def right : Set Space := {z | z.base ∉ marks ∧ 0 ≤ z.label.1}

private theorem right_open : IsOpen (point.symm ⁻¹' right) := by
  refine basic_open ⟨free_open fun a ↦ 0 ≤ a.1, Eventually.of_forall fun n z hz ↦ ?_⟩
  refine ⟨hz.1, ?_⟩
  change 0 ≤ (canon z.base (affine 1 (step n, 0) z.label)).1
  rw [free hz.1]
  simpa [affine] using add_nonneg hz.2 (show 0 ≤ step n by unfold step; positivity)

/-- The inverse translations do not converge even at one fixed point. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup Forward := by
  intro h
  let : TopologicalSpace (Forward ≃ₜ Forward) := compactOpenHomeoTopology Forward
  have ht := (h.continuous_symm.tendsto _).comp forward_limit
  rw [nhds_induced, tendsto_comap_iff] at ht
  let z := point (chart 0 top)
  have hz : z ∈ point.symm ⁻¹' right := by
    change chart 0 top ∈ right
    simp [right, chart, marks, canon]
  have he := ContinuousMap.tendsto_nhds_compactOpen.mp ht {z} isCompact_singleton _
    right_open (by rintro _ rfl; exact hz)
  obtain ⟨n, hn⟩ := he.exists
  have hn' : move (-step n) (chart 0 top) ∈ right := hn (mem_singleton z)
  rw [motion] at hn'
  have hp : 0 < step n := by unfold step; exact_mod_cast n.factorial_pos
  simp [right, marks, chart, canon, not_le.mpr hp] at hn'

end TopologyByExample.ForwardGrid
