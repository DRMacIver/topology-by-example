/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThreeColourGraph
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Arbitrarily small essential loops in the three-colour graph

Maps from locally path connected spaces see the incidence topology away from
the common limit. A projection at each vertex then detects a circuit in the
pseudocircle. The circuits give distinct characters with values in a finite
group and witness failure of semilocal simple connectedness at the common limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

namespace ThreeColourGraph

open Space

private def strip (i : ℕ) : Set Space :=
  {x | match x with
    | limit => False
    | vertex k => k % 3 = i
    | edge _ _ => True}

private theorem strip_open (i : ℕ) : IsOpen (strip i) := by
  refine op.mpr ⟨fun _ b ↦ Eventually.of_forall fun _ ↦ trivial, fun j h ↦ ?_,
    fun _ _ _ ↦ trivial⟩
  rcases h with h | ⟨n, hn⟩
  · exact False.elim h
  change (3 * n + j.val) % 3 = i at hn
  exact Eventually.of_forall fun m ↦ (show (3 * m + j.val) % 3 = i from by omega)

private def label (i : ℕ) : Space → ℕ
  | limit => 0
  | vertex k => k
  | edge k b => if k % 3 = i then k else target k b

private theorem label_cont (i : ℕ) :
    ContinuousOn (CofiniteTopology.of ∘ label i) (strip i) := by
  rw [continuousOn_open_iff (strip_open i)]
  intro U hu
  refine op.mpr ⟨?_, ?_, ?_⟩
  · rintro ⟨x, -, hx⟩ b
    have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
      CofiniteTopology.of.injective.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with k hk
    refine ⟨trivial, ?_⟩
    by_contra hn
    have h := hN (a := label i (edge k b)) hn
    simp only [label, target] at h
    split at h <;> omega
  · rintro j (hl | ⟨n, hn, hx⟩)
    · exact False.elim hl.1
    have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
      CofiniteTopology.of.injective.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with m hm
    change (3 * n + j.val) % 3 = i at hn
    refine ⟨(show (3 * m + j.val) % 3 = i from by omega), ?_⟩
    by_contra hn
    have := hN (a := 3 * m + j.val) hn
    omega
  · rintro k b (⟨hk, hx⟩ | ⟨hk, hx⟩)
    · change k % 3 = i at hk
      exact ⟨trivial, by simpa [label, hk] using hx⟩
    change target k b % 3 = i at hk
    have h : k % 3 ≠ i := by unfold target at hk; omega
    exact ⟨trivial, by simpa [label, h] using hx⟩

private theorem edges_open : IsOpen (range (fun p : ℕ × Bool ↦ edge p.1 p.2)) := by
  refine op.mpr ⟨?_, ?_, ?_⟩ <;> simp

private theorem edges_cont :
    ContinuousOn (CofiniteTopology.of : Space → CofiniteTopology Space)
      (range (fun p : ℕ × Bool ↦ edge p.1 p.2)) := by
  rw [continuousOn_open_iff edges_open]
  intro U hu
  refine op.mpr ⟨?_, by simp, by simp⟩
  rintro ⟨x, -, hx⟩ b
  have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
    (CofiniteTopology.of.injective.comp (show Injective (fun k ↦ edge k b) from
      fun _ _ h ↦ (edge.inj h).1)).injOn
  obtain ⟨N, hN⟩ := hf.bddAbove
  filter_upwards [eventually_gt_atTop N] with k hk
  exact ⟨⟨(k, b), rfl⟩, by_contra fun h ↦ hk.not_ge (hN (a := k) h)⟩

variable {Z : Type*} [TopologicalSpace Z] [LocallyPathConnectedSpace Z]

private theorem constant_local {Y : Type*} [TopologicalSpace Y]
    [TotallyPathDisconnectedSpace Y] {f : Z → Space} (hf : Continuous f)
    {z : Z} {S : Set Space} (ho : IsOpen S) (hz : f z ∈ S) {g : Space → Y}
    (hg : ContinuousOn g S) : ∀ᶠ w in 𝓝 z, g (f w) = g (f z) := by
  let W := f ⁻¹' S
  have hw : IsOpen W := ho.preimage hf
  filter_upwards [(hw.pathComponentIn z).mem_nhds (mem_pathComponentIn_self (show z ∈ W from hz))]
    with w h
  have hj : JoinedIn W z w := h
  exact (TotallyPathDisconnectedSpace.eq_of_joined _ _
    (hj.map (hg.comp hf.continuousOn fun _ h ↦ h)).joined).symm

/-- Away from the common limit, maps from locally path connected spaces
locally take values in the incidence star of the image point. -/
theorem local_star {f : Z → Space} (hf : Continuous f)
    {z : Z} (hz : f z ≠ limit) : ∀ᶠ w in 𝓝 z, f z ∈ down (f w) := by
  cases he : f z with
  | limit => exact (hz he).elim
  | edge k b =>
    have h := constant_local hf edges_open ⟨(k, b), he.symm⟩ edges_cont
    filter_upwards [h] with w hw
    rw [CofiniteTopology.of.injective hw, he]
    simp [down]
  | vertex k =>
    have hz' : f z ∈ strip (k % 3) := by rw [he]; rfl
    have h := constant_local hf (strip_open _) hz' (label_cont _)
    filter_upwards [h, hf.continuousAt.preimage_mem_nhds ((strip_open _).mem_nhds hz')] with w hw hm
    have hh := CofiniteTopology.of.injective hw
    simp only [he, label] at hh
    change f w ∈ strip (k % 3) at hm
    cases e : f w with
    | limit => exact False.elim (by rw [e] at hm; exact hm)
    | vertex l =>
      rw [e] at hh
      simp [down, show l = k from hh]
    | edge l b =>
      rw [e] at hh
      change (if l % 3 = k % 3 then l else target l b) = k at hh
      split at hh <;> simp [down, hh, eq_comm]

open Pseudocircle

/-- A pseudocircle projection centred at vertex k. Its two incoming
edges and the edge of length one use the first upper point. -/
def view (k : ℕ) : Space → Pseudocircle
  | limit => a₀
  | vertex j => if j = k then a₁ else a₀
  | edge j b =>
    if j = k then (if b then b₁ else b₀)
    else if target j b = k then b₀ else a₀

private theorem view_mono (k : ℕ) {x y : Space} (h : x ∈ down y) :
    view k x ≤ view k y := by
  cases y with
  | limit => exact le_of_eq (congrArg (view k) (show x = limit from h))
  | vertex j => exact le_of_eq (congrArg (view k) (show x = vertex j from h))
  | edge j b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl
    · exact le_rfl
    all_goals
      simp only [view]
      split_ifs <;> first | exact le_rfl | decide

private theorem view_limit (k : ℕ) {U : Set Pseudocircle} (hu : a₀ ∈ U) :
    view k ⁻¹' U ∈ 𝓝 limit := by
  let F := ⋃ m ∈ Iic k, {vertex m, edge m false, edge m true}
  let D := ⋃ x ∈ F, down x
  have hf : F.Finite := (finite_Iic k).biUnion fun m _ ↦ by simp
  have ho : IsClosed D := hf.isClosed_biUnion fun _ _ ↦ closed _
  have hz : limit ∉ D := by simp [D, F, down]
  filter_upwards [ho.isOpen_compl.mem_nhds hz] with x hx
  apply show view k x = a₀ → x ∈ view k ⁻¹' U from fun h ↦ by simpa [h] using hu
  cases x with
  | limit => rfl
  | vertex j =>
    have hj : j ≠ k := by
      rintro rfl
      exact hx (mem_iUnion₂.mpr ⟨vertex j, by simp [F], by simp [down]⟩)
    simp [view, hj]
  | edge j b =>
    have hj : k < j := by
      by_contra! h
      exact hx (mem_iUnion₂.mpr ⟨edge j b, by cases b <;> simp [F, h], by simp [down]⟩)
    simp [view, hj.ne', show target j b ≠ k from by unfold target; omega]

/-- Pseudocircle projections are continuous after every map from a locally
path connected domain. -/
theorem view_cont (k : ℕ) {f : Z → Space} (hf : Continuous f) :
    Continuous (view k ∘ f) := by
  rw [continuous_iff_continuousAt]
  intro z
  rw [ContinuousAt, tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hu
  by_cases he : f z = limit
  · change view k (f z) ∈ V at hz
    rw [he] at hz
    have h := view_limit k (hv hz)
    rw [← he] at h
    exact hf.continuousAt.preimage_mem_nhds h
  filter_upwards [local_star hf he] with w hw
  exact hv (Pseudocircle.isOpen_iff.mp ho (view_mono k hw) hz)

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

private abbrev Q {Y : Type*} [TopologicalSpace Y] (x y : Y) := Path.Homotopic.Quotient x y

private def imagePath (k : ℕ) {x y : Space} (p : Path x y) :
    Path (view k x) (view k y) where
  toFun := view k ∘ p
  continuous_toFun := view_cont k p.continuous
  source' := by simp
  target' := by simp

private def imageClass (k : ℕ) {x y : Space} (p : Q x y) :
    Q (view k x) (view k y) := by
  refine Quotient.lift (fun q ↦ Path.Homotopic.Quotient.mk (imagePath k q)) ?_ p
  rintro q r ⟨H⟩
  apply Path.Homotopic.Quotient.eq.mpr
  exact ⟨{
    toFun := view k ∘ H
    continuous_toFun := view_cont k H.continuous
    map_zero_left := fun t ↦ congrArg (view k) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (view k) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (view k) (H.prop' s t ht)
  }⟩

open Path.Homotopic.Quotient

private theorem image_trans (k : ℕ) {x y z : Space} (p : Q x y) (q : Q y z) :
    imageClass k (p.trans q) = (imageClass k p).trans (imageClass k q) := by
  induction p using Path.Homotopic.Quotient.ind
  induction q using Path.Homotopic.Quotient.ind
  rename_i p q
  apply congrArg Path.Homotopic.Quotient.mk
  ext t
  change view k ((p.trans q) t) = ((imagePath k p).trans (imagePath k q)) t
  rw [Path.trans_apply, Path.trans_apply]
  split <;> rfl

private theorem image_symm (k : ℕ) {x y : Space} (p : Q x y) :
    imageClass k p.symm = (imageClass k p).symm := by
  induction p using Path.Homotopic.Quotient.ind
  rfl

private def imageGroup (k : ℕ) :
    FundamentalGroup Space limit →* FundamentalGroup Pseudocircle a₀ where
  toFun g := FundamentalGroup.fromPath (imageClass k g.toPath)
  map_one' := rfl
  map_mul' _ _ := congrArg FundamentalGroup.fromPath (image_trans k _ _)

private def jump {x y : Space} (h : x ∈ down y) : Path x y :=
  ((ThreeColourGraph.spec.mpr h).joinedIn (F := ({x, y} : Set Space))
    (by simp) (by simp)).symm.somePath

private theorem jump_mem {x y : Space} (h : x ∈ down y) {U : Set Space} (hx : x ∈ U)
    (hy : y ∈ U) (t : I) : jump h t ∈ U := by
  have hm := ((ThreeColourGraph.spec.mpr h).joinedIn (F := ({x, y} : Set Space))
    (by simp) (by simp)).symm.somePath_mem t
  exact (show ({x, y} : Set Space) ⊆ U from insert_subset hx (singleton_subset_iff.mpr hy)) hm

open AlexandrovLoops

private theorem image_jump (k : ℕ) {x y : Space} (h : x ∈ down y) :
    imageClass k (Path.Homotopic.Quotient.mk (jump h)) =
      step (Pseudocircle.spec (view_mono k h)) := by
  refine AlexandrovLoops.unique _ (imagePath k (jump h)) ?_
  intro t
  apply Pseudocircle.spec
  exact view_mono k (jump_mem h (U := {z | x ∈ down z})
    (by cases x <;> simp [down]) h t)

private def circuit : Q a₀ a₀ :=
  (((step (Pseudocircle.spec (show a₀ ≤ b₀ by decide))).trans
    (step (Pseudocircle.spec (show a₁ ≤ b₀ by decide))).symm).trans
      (step (Pseudocircle.spec (show a₁ ≤ b₁ by decide)))).trans
        (step (Pseudocircle.spec (show a₀ ≤ b₁ by decide))).symm

private theorem generator : Subgroup.zpowers (FundamentalGroup.fromPath circuit) = ⊤ := by
  let s (y : Pseudocircle) (_ : Nonempty (Q a₀ y)) := Pseudocircle.tree y
  apply AlexandrovLoops.generate s
  intro y z hy h
  have hz : y ≤ z := h.mem_open (Pseudocircle.isOpen_iff.mpr (IsUpperSet.Ici y)) self_mem_Ici
  rcases Pseudocircle.le_def.mp hz with rfl | hlow
  · unfold AlexandrovLoops.edge
    rw [AlexandrovLoops.step_self, trans_refl, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  cases y <;> cases z <;> simp [Pseudocircle.IsLow] at hlow
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  · let q := step (Pseudocircle.spec (show a₀ ≤ b₀ by decide))
    change FundamentalGroup.fromPath (((q.trans (step h).symm).trans (step h)).trans q.symm) ∈ _
    rw [trans_assoc q, symm_trans, trans_refl, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  exact Subgroup.mem_zpowers _

private abbrev C₂ := Multiplicative (ZMod 2)

private theorem character : ∃ χ : FundamentalGroup Pseudocircle a₀ →* C₂,
    χ (FundamentalGroup.fromPath circuit) ≠ 1 := by
  let e := (Pseudocircle.fundamentalGroup a₀).some
  let χ := (AddMonoidHom.toMultiplicative (Int.castAddHom (ZMod 2))).comp e.toMonoidHom
  refine ⟨χ, fun h ↦ ?_⟩
  have hker : ⊤ ≤ χ.ker := generator ▸ (Subgroup.zpowers_le.mpr h)
  have he := hker (Subgroup.mem_top (e.symm (Multiplicative.ofAdd 1)))
  change χ (e.symm (Multiplicative.ofAdd 1)) = 1 at he
  simp [χ] at he

private theorem finite_characters {G : Type} [Group G] (h : Group.FG G) :
    Finite (G →* C₂) := by
  obtain ⟨A, hA, φ, hs⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp h
  refine Finite.of_injective (fun χ : G →* C₂ ↦ fun a ↦ χ (φ (FreeGroup.of a))) ?_
  intro χ ψ hχ
  have he : χ.comp φ = ψ.comp φ := FreeGroup.ext_hom _ _ (congrFun hχ)
  ext g
  obtain ⟨a, rfl⟩ := hs g
  exact DFunLike.congr_fun he a

private def leg (k m : ℕ) (b : Bool) (h : target k b = m) : Path (vertex k) (vertex m) :=
  (jump (show vertex k ∈ down (edge k b) by simp [down])).trans
    (jump (show vertex m ∈ down (edge k b) by simp [down, h])).symm

private def square (k : ℕ) : Path (vertex (k + 1)) (vertex (k + 1)) :=
  (((leg k (k + 1) false rfl).symm.trans (leg k (k + 4) true rfl)).trans
    (leg (k + 4) (k + 5) false rfl)).trans (leg (k + 1) (k + 5) true rfl).symm

private def tour {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a) :
    Q a a :=
  (step ha).trans ((step hb).symm.trans ((step hc).trans ((step hd).symm.trans
    ((step he).trans ((step hf).symm.trans ((step hg).trans (step hi).symm))))))

private theorem tour_main {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a)
    (ea : a = a₀) (eb : b = b₀) (ec : c = a₁) (ed : d = b₁) (ee : e = a₀)
    (ef : f = a₀) (eg : g = a₀) (ei : i = a₀) :
    tour ha hb hc hd he hf hg hi = circuit.cast ea ea := by
  subst a b c d e f g i
  simp [tour, circuit, AlexandrovLoops.step_self]

private theorem tour_zero {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a)
    (ea : a = a₀) (eb : b = a₀) (ec : c = a₀) (ed : d = a₀) (ee : e = a₀)
    (ef : f = a₀) (eg : g = a₀) (ei : i = a₀) :
    tour ha hb hc hd he hf hg hi = Path.Homotopic.Quotient.refl a := by
  subst a b c d e f g i
  simp [tour, AlexandrovLoops.step_self]

private theorem square_image (k : ℕ) :
    imageClass k (Path.Homotopic.Quotient.mk (square k)) =
      circuit.cast (by simp [view]) (by simp [view]) := by
  simp only [square, leg, Path.trans_symm, Path.symm_symm, mk_trans, mk_symm, trans_assoc,
    image_trans, image_jump, image_symm]
  apply tour_main <;> simp [view, target] <;> omega

private theorem other_image (k j : ℕ) (h : k ≠ j) (h₁ : k ≠ j + 1)
    (h₄ : k ≠ j + 4) (h₅ : k ≠ j + 5) :
    imageClass k (Path.Homotopic.Quotient.mk (square j)) =
      Path.Homotopic.Quotient.refl (view k (vertex (j + 1))) := by
  simp only [square, leg, Path.trans_symm, Path.symm_symm, mk_trans, mk_symm, trans_assoc,
    image_trans, image_jump, image_symm]
  apply tour_zero <;>
    simp only [view, Bool.false_eq_true, ↓reduceIte, target, Bool.toNat_false, mul_zero,
      add_zero, ite_eq_right_iff, reduceCtorEq, imp_false, Bool.toNat_true, mul_one] <;>
    (try split_ifs) <;> first | rfl | omega

private def walk (k : ℕ) (x : ℝ) : Space :=
  if x = (⌊x⌋₊ : ℝ) then vertex (k + ⌊x⌋₊) else edge (k + ⌊x⌋₊) false

private theorem walk_cont (k : ℕ) : ContinuousOn (walk k) (Ici 0) := by
  intro x hx
  change 0 ≤ x at hx
  rw [ContinuousWithinAt, tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hx'⟩ := mem_nhds_iff.mp hu
  let n := ⌊x⌋₊
  have hlow : (n : ℝ) ≤ x := Nat.floor_le hx
  have hhigh : x < (n : ℝ) + 1 := Nat.lt_floor_add_one _
  by_cases he : x = (n : ℝ)
  · have hm : vertex (k + n) ∈ V := by
      change walk k x ∈ V at hx'
      rw [walk, ite_eq_left he] at hx'
      exact hx'
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioo_mem_nhds (show (n : ℝ) - 1 < x by linarith) hhigh)] with y hy hy'
    apply hv
    have hl : (⌊y⌋₊ : ℝ) ≤ y := Nat.floor_le hy
    have hh := Nat.lt_floor_add_one y
    have ha : ⌊y⌋₊ ≤ n := by
      have hh' : (⌊y⌋₊ : ℝ) < (n : ℝ) + 1 := hl.trans_lt hy'.2
      exact Nat.le_of_lt_succ (by exact_mod_cast hh')
    have hb : n ≤ ⌊y⌋₊ + 1 := by
      have hh' : (n : ℝ) < (⌊y⌋₊ : ℝ) + 1 + 1 := by linarith [hy'.1]
      exact Nat.le_of_lt_succ (by exact_mod_cast hh')
    unfold walk
    split
    next h =>
      have h1 : n < ⌊y⌋₊ + 1 := by
        have : (n : ℝ) < (⌊y⌋₊ : ℝ) + 1 := by linarith [hy'.1]
        exact_mod_cast this
      rwa [show ⌊y⌋₊ = n from by omega]
    apply (op.mp ho).2.2
    rcases Nat.eq_or_lt_of_le ha with h | h
    · exact .inl (h.symm ▸ hm)
    right
    rwa [show target (k + ⌊y⌋₊) false = k + n from by simp [target]; omega]
  have ht := lt_of_le_of_ne hlow (Ne.symm he)
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (Ioo_mem_nhds ht hhigh)] with y hy hy'
  have hf : ⌊y⌋₊ = n := (Nat.floor_eq_iff hy).mpr ⟨hy'.1.le, hy'.2⟩
  apply hv
  change walk k x ∈ V at hx'
  rw [walk, ite_eq_right he] at hx'
  rw [walk, hf, ite_eq_right hy'.1.ne']
  exact hx'

private def arrival (k : ℕ) (t : I) : Space :=
  if t = 0 then limit else walk k ((t.val)⁻¹ - 1)

private theorem tail {U : Set Space} (ho : IsOpen U) (hu : limit ∈ U) :
    ∃ N, ∀ k ≥ N, vertex k ∈ U ∧ ∀ b, edge k b ∈ U := by
  obtain ⟨m₀,h₀⟩ := eventually_atTop.mp ((op.mp ho).2.1 0 (.inl hu))
  obtain ⟨m₁,h₁⟩ := eventually_atTop.mp ((op.mp ho).2.1 1 (.inl hu))
  obtain ⟨m₂,h₂⟩ := eventually_atTop.mp ((op.mp ho).2.1 2 (.inl hu))
  refine ⟨3 * (m₀ + m₁ + m₂), fun k hk ↦ ?_⟩
  have h : vertex k ∈ U := by
    rcases (show k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 by omega) with h|h|h
    · convert h₀ (k / 3) (by omega) using 2
      change k = 3 * (k / 3) + 0
      omega
    · convert h₁ (k / 3) (by omega) using 2
      change k = 3 * (k / 3) + 1
      omega
    convert h₂ (k / 3) (by omega) using 2
    change k = 3 * (k / 3) + 2
    omega
  exact ⟨h, fun b ↦ (op.mp ho).2.2 k b (.inl h)⟩

private theorem arrival_cont (k : ℕ) : Continuous (arrival k) := by
  rw [continuous_iff_continuousAt]
  intro t
  have hp (s : I) (hs : s ≠ 0) : 0 < s.val := by
    exact lt_of_le_of_ne s.property.1 (Ne.symm (fun he ↦ hs (Subtype.ext he)))
  by_cases ht : t = 0
  · subst t
    rw [ContinuousAt, tendsto_def]
    intro U hu
    obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
    obtain ⟨N, hn⟩ := tail ho (by simpa [arrival] using h)
    have he : ∀ᶠ s : I in 𝓝 0, s.val < ((N : ℝ) + 1)⁻¹ :=
      continuous_subtypeVal.continuousAt.eventually
        (gt_mem_nhds (show ((0 : I) : ℝ) < ((N : ℝ) + 1)⁻¹ by
          simp only [Icc.coe_zero, inv_pos]; positivity))
    filter_upwards [he] with s hs
    apply hv
    rw [arrival]
    split
    · simpa [arrival] using h
    next hs' =>
      have h1 : (N : ℝ) + 1 < s.val⁻¹ :=
        (lt_inv_comm₀ (hp s hs') (by positivity)).mp hs
      have h2 : N ≤ ⌊s.val⁻¹ - 1⌋₊ := Nat.le_floor (by linarith)
      have hh := hn (k + ⌊s.val⁻¹ - 1⌋₊) (by omega)
      unfold walk
      split
      · exact hh.1
      exact hh.2 _
  have he : ∀ᶠ s in 𝓝 t, s ≠ 0 := isOpen_ne.mem_nhds ht
  have hm (s : I) (hs : s ≠ 0) : s.val⁻¹ - 1 ∈ Ici (0 : ℝ) :=
    sub_nonneg.mpr (one_le_inv₀ (hp s hs) |>.mpr s.property.2)
  have hc : ContinuousAt (fun s : I ↦ s.val⁻¹ - 1) t :=
    (continuous_subtypeVal.continuousAt.inv₀ (hp t ht).ne').sub continuousAt_const
  have hct : ContinuousAt (walk k ∘ fun s : I ↦ s.val⁻¹ - 1) t :=
    Tendsto.comp (walk_cont k _ (hm t ht)) (tendsto_nhdsWithin_iff.mpr ⟨hc, he.mono hm⟩)
  refine hct.congr_of_eventuallyEq ?_
  exact he.mono fun s hs ↦ by simp [arrival, hs]

private def approach (k : ℕ) : Path limit (vertex k) where
  toFun := arrival k
  continuous_toFun := arrival_cont k
  source' := by simp [arrival]
  target' := by simp [arrival, walk]

private def loop (k : ℕ) : Path limit limit :=
  ((approach (k + 1)).trans (square k)).trans (approach (k + 1)).symm

private theorem main_value (χ : FundamentalGroup Pseudocircle a₀ →* C₂)
    {a : Pseudocircle} (h : a = a₀) (r : Q a₀ a) :
    χ (FundamentalGroup.fromPath ((r.trans (circuit.cast h h)).trans r.symm)) =
      χ (FundamentalGroup.fromPath circuit) := by
  subst a
  let g := FundamentalGroup.fromPath r
  change χ (g⁻¹ * (FundamentalGroup.fromPath circuit * g)) = _
  rw [map_mul, map_mul, map_inv]
  simp [mul_comm]

private def elem (k : ℕ) : FundamentalGroup Space limit :=
  FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (loop k))

private theorem loop_value (χ : FundamentalGroup Pseudocircle a₀ →* C₂)
    (k : ℕ) : χ (imageGroup k (elem k)) = χ (FundamentalGroup.fromPath circuit) := by
  change χ (FundamentalGroup.fromPath (imageClass k (Path.Homotopic.Quotient.mk (loop k)))) = _
  rw [loop, mk_trans, mk_trans, mk_symm, image_trans, image_trans, image_symm, square_image]
  exact main_value χ _ _

private theorem other_value (k j : ℕ) (h : k ≠ j) (h₁ : k ≠ j + 1) (h₄ : k ≠ j + 4)
    (h₅ : k ≠ j + 5) : imageGroup k (elem j) = 1 := by
  change FundamentalGroup.fromPath (imageClass k (Path.Homotopic.Quotient.mk (loop j))) = _
  rw [loop, mk_trans, mk_trans, mk_symm, image_trans, image_trans, image_symm,
    other_image k j h h₁ h₄ h₅, trans_refl, trans_symm]
  rfl

/-- The graph has infinitely many distinct characters on the fundamental
group at the common limit with values in a cyclic group of order two. -/
theorem characters : Infinite (FundamentalGroup Space limit →* Multiplicative (ZMod 2)) := by
  obtain ⟨χ, hχ⟩ := character
  apply Infinite.of_injective (fun n : ℕ ↦ χ.comp (imageGroup (6 * n)))
  intro n m h
  by_contra he
  have hv := DFunLike.congr_fun h (elem (6 * n))
  simp only [MonoidHom.comp_apply, loop_value,
    other_value (6 * m) (6 * n) (by omega) (by omega) (by omega) (by omega), map_one] at hv
  exact hχ hv

/-- The fundamental group at the common limit is not finitely generated. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := characters
  have := finite_characters (h.out limit)
  exact _root_.not_finite (FundamentalGroup Space limit →* C₂)

private theorem jump_subset {x y : Space} {h : x ∈ down y} {U : Set Space} (hx : x ∈ U)
    (hy : y ∈ U) : range (jump h) ⊆ U :=
  range_subset_iff.mpr (jump_mem h hx hy)

private theorem leg_subset {N k m : ℕ} {b : Bool} {h : target k b = m} {U : Set Space}
    (ht : ∀ n ≥ N, vertex n ∈ U ∧ ∀ b, edge n b ∈ U) (hk : N ≤ k) (hm : N ≤ m) :
    range (leg k m b h) ⊆ U := by
  rw [leg, Path.trans_range, Path.symm_range]
  exact union_subset (jump_subset (ht k hk).1 ((ht k hk).2 b))
    (jump_subset (ht m hm).1 ((ht k hk).2 b))

private theorem loop_small {U : Set Space} (hu : U ∈ 𝓝 limit) :
    ∃ k, ∀ t, loop k t ∈ U := by
  obtain ⟨V, hv, ho, hw⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := tail ho hw
  have ha : range (approach (k + 1)) ⊆ V := by
    apply range_subset_iff.mpr
    intro t
    change arrival (k + 1) t ∈ V
    rw [arrival]
    split
    · exact hw
    unfold walk
    split
    · exact (hk _ (by omega)).1
    exact (hk _ (by omega)).2 _
  have hs : range (square k) ⊆ V := by
    simp only [square, Path.trans_range, Path.symm_range, union_subset_iff]
    exact ⟨⟨⟨leg_subset hk le_rfl (by omega), leg_subset hk le_rfl (by omega)⟩,
      leg_subset hk (by omega) (by omega)⟩, leg_subset hk (by omega) (by omega)⟩
  refine ⟨k, range_subset_iff.mp (Subset.trans ?_ hv)⟩
  rw [loop, Path.trans_range, Path.trans_range, Path.symm_range]
  exact union_subset (union_subset ha hs) ha

/-- Every neighbourhood of the common limit contains an essential based loop. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨U, hu, hc⟩ := h limit
  obtain ⟨k, hk⟩ := loop_small hu
  have he : elem k = 1 := congrArg FundamentalGroup.fromPath
    (Path.Homotopic.Quotient.eq.mpr (hc (loop k) hk))
  obtain ⟨χ, hχ⟩ := character
  exact hχ ((loop_value χ k).symm.trans (by rw [he, map_one, map_one]))

end ThreeColourGraph

end TopologyByExample
