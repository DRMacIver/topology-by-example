/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.BallPush
import TopologyByExample.OpenProblems.Resolved.PlaneAction
import Mathlib.Tactic

/-!
# The homeomorphism group of the Hilbert cube is topologically simple

Let `N` be a closed normal subgroup of the homeomorphism group of the Hilbert cube which contains a
map `n₀` other than the identity. There is a nonempty open set `U` which is disjoint from its image
under `n₀`. The commutator of two homeomorphisms supported in `U` belongs to `N`. A slab, that is,
the set of the points at which one coordinate misses a neighbourhood of an end point of the
interval, is mapped into `U` by some homeomorphism. Therefore the commutators of homeomorphisms
supported in a slab belong to `N`. It follows that `N` contains a homeomorphism `R` which exchanges
two infinite blocks of coordinates, up to a reflection of the interval. If `a` acts as a given
homeomorphism `h` on the first block, the commutator of `a` and `R` also acts as `h` on this
block. As the first block may contain any finite set of coordinates, `h` is a limit of
members of `N`.

V. Uspenskij (*On subgroups of minimal topological groups*, arXiv:math/0004119) records that this
group is known to be simple; that result is not used here. E. Glasner and M. Megrelishvili ask
whether the group is reflexively trivial, and note that it is enough to show that it is
topologically simple. That deduction is not formalised here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Resolved.SimpleHomeo

open PlaneAction

/-- The Hilbert cube. -/
local notation "Q" => ℕ → unitInterval

/-! ### Commutators -/

/-- Commutators of homeomorphisms with a small support belong to a normal subgroup. -/
private theorem commutator_mem {X : Type} [TopologicalSpace X] {N : Subgroup (X ≃ₜ X)}
    (hN : N.Normal) {n₀ : X ≃ₜ X} (h₀ : n₀ ∈ N) {U : Set X} (hU : ∀ x ∈ U, n₀ x ∉ U)
    {a b : X ≃ₜ X} (ha : ∀ x ∉ U, a x = x) (hb : ∀ x ∉ U, b x = x) :
    a * b * a⁻¹ * b⁻¹ ∈ N := by
  -- `b'` is supported in the image of `U`
  let b' := n₀ * b⁻¹ * n₀⁻¹
  have hbi : ∀ x ∉ U, b⁻¹ x = x := fun x hx ↦ b.symm_apply_eq.2 (hb x hx).symm
  have hb' : ∀ x ∈ U, b' x = x := fun x hx ↦ by
    have h1 : n₀.symm x ∉ U := fun h ↦ hU _ h (by rwa [n₀.apply_symm_apply])
    change n₀ (b⁻¹ (n₀.symm x)) = x
    rw [hbi _ h1, n₀.apply_symm_apply]
  have hcomm : a * b' = b' * a := by
    refine Homeomorph.ext fun x ↦ ?_
    change a (b' x) = b' (a x)
    by_cases hx : x ∈ U
    · have h1 : a x ∈ U := by
        by_contra h
        have h2 : a x = x := a.injective (ha _ h)
        exact h (by rwa [h2])
      rw [hb' x hx, hb' _ h1]
    · have h1 : b' x ∉ U := fun h ↦ hx (b'.injective (hb' _ h) ▸ h)
      rw [ha x hx, ha _ h1]
  have h1 : b * b' ∈ N := by
    have h2 := N.mul_mem (hN.conj_mem _ h₀ b) (N.inv_mem h₀)
    have h3 : b * n₀ * b⁻¹ * n₀⁻¹ = b * b' := by
      simp only [b']
      group
    rwa [h3] at h2
  have h2 := N.mul_mem (hN.conj_mem _ h1 a) (N.inv_mem h1)
  have h3 : a * (b * b') * a⁻¹ * (b * b')⁻¹ = a * b * a⁻¹ * b⁻¹ := by
    calc a * (b * b') * a⁻¹ * (b * b')⁻¹ = a * b * (b' * a⁻¹) * b'⁻¹ * b⁻¹ := by group
      _ = a * b * (a⁻¹ * b') * b'⁻¹ * b⁻¹ := by
        rw [show b' * a⁻¹ = a⁻¹ * b' by
          rw [← mul_left_cancel_iff (a := a), ← mul_assoc, hcomm]; group]
      _ = a * b * a⁻¹ * b⁻¹ := by group
  rwa [h3] at h2

/-- Commutators of homeomorphisms supported in a set which can be moved into a small set. -/
private theorem commutator_mem_of_push {X : Type} [TopologicalSpace X] {N : Subgroup (X ≃ₜ X)}
    (hN : N.Normal) {n₀ : X ≃ₜ X} (h₀ : n₀ ∈ N) {U : Set X} (hU : ∀ x ∈ U, n₀ x ∉ U)
    {S : Set X} {g : X ≃ₜ X} (hg : ∀ x ∈ S, g x ∈ U)
    {a b : X ≃ₜ X} (ha : ∀ x ∉ S, a x = x) (hb : ∀ x ∉ S, b x = x) :
    a * b * a⁻¹ * b⁻¹ ∈ N := by
  have key {c : X ≃ₜ X} (hc : ∀ x ∉ S, c x = x) : ∀ x ∉ U, (g * c * g⁻¹) x = x := fun x hx ↦ by
    have h1 : g.symm x ∉ S := fun h ↦ hx (by simpa using hg _ h)
    change g (c (g.symm x)) = x
    rw [hc _ h1, g.apply_symm_apply]
  have h1 := hN.conj_mem _ (commutator_mem hN h₀ hU (key ha) (key hb)) g⁻¹
  have h2 : g⁻¹ * (g * a * g⁻¹ * (g * b * g⁻¹) * (g * a * g⁻¹)⁻¹ * (g * b * g⁻¹)⁻¹) * g⁻¹⁻¹ =
      a * b * a⁻¹ * b⁻¹ := by group
  rwa [h2] at h1

/-! ### Slabs -/

/-- The set of points at which one coordinate belongs to a closed set without a given end point can
be moved into any nonempty open set. -/
private theorem exists_slab_push {U : Set Q} (hU : IsOpen U) (hne : U.Nonempty) (k₀ : ℕ)
    {e₀ : unitInterval} (he₀ : e₀ = 0 ∨ e₀ = 1) {T : Set unitInterval} (hT : IsClosed T)
    (heT : e₀ ∉ T) : ∃ g : Q ≃ₜ Q, ∀ x, x k₀ ∈ T → g x ∈ U := by
  classical
  obtain ⟨y, hy⟩ := hne
  obtain ⟨F, u, hu, hFU⟩ := isOpen_pi_iff.1 hU y hy
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset F
  let F' : Finset ℕ := insert k (insert k₀ F)
  have hkF : k ∈ F' := Finset.mem_insert_self _ _
  have hk₀F : k₀ ∈ F' := Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have hFF {i : ℕ} (hi : i ∈ F) : i ∈ F' :=
    Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hi)
  let O : Set ({i // i ∈ F'} → unitInterval) :=
    ⋂ i : {i // i ∈ F}, (fun z ↦ z ⟨i, hFF i.property⟩) ⁻¹' u i
  have hO : IsOpen O := isOpen_iInter_of_finite fun i ↦
    (hu i i.property).1.preimage
      (continuous_apply (A := fun _ : {i // i ∈ F'} ↦ unitInterval) ⟨i, hFF i.property⟩)
  obtain ⟨g₀, hg₀⟩ := BallPush.exists_cube_push (ι := {i // i ∈ F'}) (e := fun _ ↦ e₀)
    (q := fun i ↦ if i.val = k then 0 else y i) (i := ⟨k₀, hk₀F⟩) (j := ⟨k, hkF⟩) he₀
    (.inl (ite_eq_left rfl)) (P := (fun z ↦ z ⟨k₀, hk₀F⟩) ⁻¹' T)
    (hT.preimage (continuous_apply (A := fun _ : {i // i ∈ F'} ↦ unitInterval) ⟨k₀, hk₀F⟩))
    heT hO (mem_iInter.2 fun i ↦ by
      have h1 : i.val ≠ k := fun h ↦ hk (h ▸ i.property)
      change (if i.val = k then 0 else y i) ∈ u i
      rw [ite_eq_right h1]
      exact (hu i i.property).2)
  let H := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ F') fun _ : ℕ ↦ unitInterval
  refine ⟨H.trans ((g₀.prodCongr (Homeomorph.refl _)).trans H.symm), fun x hx ↦ hFU fun i hi ↦ ?_⟩
  have h1 := mem_iInter.1 (hg₀ (H x).1 hx) ⟨i, hi⟩
  have h2 : (H.trans ((g₀.prodCongr (Homeomorph.refl _)).trans H.symm)) x i =
      g₀ (H x).1 ⟨i, hFF hi⟩ := dite_eq_left (hFF hi)
  rw [h2]
  exact h1

/-! ### Blocks of coordinates -/

/-- The indices: two infinite blocks and one additional index. -/
private abbrev Block : Type := ℕ ⊕ ℕ ⊕ Unit

private theorem exists_block (n : ℕ) : ∃ β : Block ≃ ℕ, ∀ j < n, β (.inl j) = j := by
  let f : Block → ℕ
    | .inl j => if j < n then j else n + 2 * (j - n)
    | .inr (.inl j) => n + 2 * j + 3
    | .inr (.inr _) => n + 1
  have hf : Function.Bijective f := by
    constructor
    · rintro (i | i | i) (j | j | j) h <;> simp only [f] at h
      · have : i = j := by split_ifs at h <;> omega
        rw [this]
      · split_ifs at h <;> omega
      · split_ifs at h <;> omega
      · split_ifs at h <;> omega
      · have : i = j := by omega
        rw [this]
      · omega
      · split_ifs at h <;> omega
      · omega
      · rfl
    · intro i
      by_cases h : i < n
      · exact ⟨.inl i, ite_eq_left h⟩
      rcases Nat.even_or_odd' (i - n) with ⟨k, hk | hk⟩
      · refine ⟨.inl (n + k), ?_⟩
        simp only [f]
        rw [ite_eq_right (by omega)]
        omega
      · rcases k with _ | k
        · exact ⟨.inr (.inr ()), by simp only [f]; omega⟩
        · exact ⟨.inr (.inl k), by simp only [f]; omega⟩
  exact ⟨Equiv.ofBijective f hf, fun j hj ↦ ite_eq_left hj⟩

private theorem mem_square (s t : unitInterval) :
    ((2 * (s : ℝ) - 1, 2 * (t : ℝ) - 1) : Plane) ∈ Metric.closedBall (0 : Plane) 1 := by
  rw [mem_closedBall_zero_iff, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
  refine max_le (abs_le.2 ⟨?_, ?_⟩) (abs_le.2 ⟨?_, ?_⟩) <;>
    linarith [s.property.1, s.property.2, t.property.1, t.property.2]

private theorem bounds_square (w : Square) :
    w.val.1 ∈ Icc (-1 : ℝ) 1 ∧ w.val.2 ∈ Icc (-1 : ℝ) 1 := by
  have h := mem_closedBall_zero_iff.1 w.property
  rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs] at h
  exact ⟨abs_le.1 ((le_max_left _ _).trans h), abs_le.1 ((le_max_right _ _).trans h)⟩

private noncomputable def half (r : ℝ) (h : r ∈ Icc (-1 : ℝ) 1) : unitInterval :=
  ⟨(r + 1) / 2, by linarith [h.1], by linarith [h.2]⟩

/-- The coordinates of the cube arranged as a sequence of squares and an interval. -/
private noncomputable def toPrism (β : Block ≃ ℕ) : Q ≃ₜ Prism where
  toFun x := (fun j ↦ ⟨_, mem_square (x (β (.inl j))) (x (β (.inr (.inl j))))⟩,
    x (β (.inr (.inr ()))))
  invFun m i := match β.symm i with
    | .inl j => half _ (bounds_square (m.1 j)).1
    | .inr (.inl j) => half _ (bounds_square (m.1 j)).2
    | .inr (.inr _) => m.2
  left_inv x := by
    ext i
    obtain ⟨b, rfl⟩ := β.surjective i
    simp only [β.symm_apply_apply]
    rcases b with j | j | j
    · simp only [half]
      ring
    · simp only [half]
      ring
    · rfl
  right_inv m := by
    refine Prod.ext (funext fun j ↦ Subtype.ext (Prod.ext ?_ ?_)) ?_
    · simp only [β.symm_apply_apply, half]
      ring
    · simp only [β.symm_apply_apply, half]
      ring
    · simp only [β.symm_apply_apply]
  continuous_toFun := by
    refine (continuous_pi fun j ↦ Continuous.subtype_mk ?_ _).prodMk (continuous_apply _)
    fun_prop
  continuous_invFun := by
    refine continuous_pi fun i ↦ ?_
    rcases β.symm i with j | j | j
    · refine Continuous.subtype_mk ?_ _
      fun_prop
    · refine Continuous.subtype_mk ?_ _
      fun_prop
    · exact continuous_snd

/-- Conjugation by a homeomorphism. -/
private def conj {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (Φ : X ≃ₜ Y) :
    (Y ≃ₜ Y) →* (X ≃ₜ X) where
  toFun g := Φ.trans (g.trans Φ.symm)
  map_one' := Homeomorph.ext fun x ↦ Φ.symm_apply_apply x
  map_mul' g g' := Homeomorph.ext fun x ↦ by
    change Φ.symm (g (g' (Φ x))) = Φ.symm (g (Φ (Φ.symm (g' (Φ x)))))
    rw [Φ.apply_symm_apply]

/-- A nontrivial normal subgroup contains an exchange of two infinite blocks of coordinates. -/
private theorem exists_exchange {N : Subgroup (Q ≃ₜ Q)} (hN : N.Normal) {n₀ : Q ≃ₜ Q}
    (h₀ : n₀ ∈ N) (hne : n₀ ≠ 1) (β : Block ≃ ℕ) :
    ∃ R ∈ N, ∀ x j, R x (β (.inl j)) = unitInterval.symm (x (β (.inr (.inl j)))) := by
  obtain ⟨U, hU, hUne, hdisj⟩ : ∃ U : Set Q, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, n₀ x ∉ U := by
    obtain ⟨x, hx⟩ : ∃ x, n₀ x ≠ x := by
      by_contra! h
      exact hne (Homeomorph.ext h)
    obtain ⟨V, W, hV, hW, hxV, hxW, hd⟩ := t2_separation hx
    exact ⟨W ∩ n₀ ⁻¹' V, hW.inter (hV.preimage n₀.continuous), ⟨x, hxW, hxV⟩,
      fun y hy h ↦ disjoint_left.1 hd hy.2 h.1⟩
  let Φ := toPrism β
  let k₀ := β (.inr (.inr ()))
  have key {S : Set unitInterval} (hS : IsClosed S) {e₀ : unitInterval} (he₀ : e₀ = 0 ∨ e₀ = 1)
      (heS : e₀ ∉ S) {a b : Prism ≃ₜ Prism} (ha : ∀ m : Prism, m.2 ∉ S → a m = m)
      (hb : ∀ m : Prism, m.2 ∉ S → b m = m) : a * b * a⁻¹ * b⁻¹ ∈ N.comap (conj Φ) := by
    obtain ⟨g, hg⟩ := exists_slab_push hU hUne k₀ he₀ hS heS
    have h1 {c : Prism ≃ₜ Prism} (hc : ∀ m : Prism, m.2 ∉ S → c m = m) :
        ∀ x ∉ {x : Q | x k₀ ∈ S}, conj Φ c x = x := fun x hx ↦ by
      change Φ.symm (c (Φ x)) = x
      rw [hc _ hx, Φ.symm_apply_apply]
    rw [Subgroup.mem_comap, map_mul, map_mul, map_mul, map_inv, map_inv]
    exact commutator_mem_of_push hN h₀ hdisj (S := {x : Q | x k₀ ∈ S}) hg (h1 ha) (h1 hb)
  obtain ⟨R, hR, hRm⟩ := exists_rotation_mem (N := N.comap (conj Φ)) (hN.comap _)
    (fun a b ha hb ↦ key (S := {σ | (σ : ℝ) ≤ 5 / 6})
      (isClosed_le continuous_subtypeVal continuous_const) (e₀ := 1) (.inr rfl) (by
        change ¬ ((1 : unitInterval) : ℝ) ≤ 5 / 6
        norm_num) (fun m hm ↦ ha m (not_le.1 hm)) fun m hm ↦ hb m (not_le.1 hm))
    (fun a b ha hb ↦ key (S := {σ | 1 / 6 ≤ (σ : ℝ)})
      (isClosed_le continuous_const continuous_subtypeVal) (e₀ := 0) (.inl rfl) (by
        change ¬ 1 / 6 ≤ ((0 : unitInterval) : ℝ)
        norm_num) (fun m hm ↦ ha m (not_le.1 hm)) fun m hm ↦ hb m (not_le.1 hm))
  refine ⟨conj Φ R, hR, fun x j ↦ Subtype.ext ?_⟩
  have h1 : Φ (conj Φ R x) = R (Φ x) := Φ.apply_symm_apply _
  have h2 := congrArg Prod.fst ((hRm (Φ x)).2 j)
  rw [← h1] at h2
  have h3 : 2 * (conj Φ R x (β (.inl j)) : ℝ) - 1 = -(2 * (x (β (.inr (.inl j))) : ℝ) - 1) := h2
  rw [unitInterval.coe_symm_eq]
  linarith

/-- The action of a homeomorphism on the first block. -/
private def onBlock (β : Block ≃ ℕ) (h : Q ≃ₜ Q) : Q ≃ₜ Q where
  toFun x i := match β.symm i with
    | .inl j => h (fun k ↦ x (β (.inl k))) j
    | .inr b => x (β (.inr b))
  invFun x i := match β.symm i with
    | .inl j => h.symm (fun k ↦ x (β (.inl k))) j
    | .inr b => x (β (.inr b))
  left_inv x := by
    funext i
    obtain ⟨b, rfl⟩ := β.surjective i
    rcases b with j | b <;> simp only [β.symm_apply_apply, h.symm_apply_apply]
  right_inv x := by
    funext i
    obtain ⟨b, rfl⟩ := β.surjective i
    rcases b with j | b <;> simp only [β.symm_apply_apply, h.apply_symm_apply]
  continuous_toFun := by
    refine continuous_pi fun i ↦ ?_
    rcases β.symm i with j | b
    · exact (continuous_apply j).comp (h.continuous.comp (by fun_prop))
    · exact continuous_apply _
  continuous_invFun := by
    refine continuous_pi fun i ↦ ?_
    rcases β.symm i with j | b
    · exact (continuous_apply j).comp (h.symm.continuous.comp (by fun_prop))
    · exact continuous_apply _

private theorem onBlock_inl (β : Block ≃ ℕ) (h : Q ≃ₜ Q) (x : Q) (j : ℕ) :
    onBlock β h x (β (.inl j)) = h (fun k ↦ x (β (.inl k))) j := by
  change (match β.symm (β (.inl j)) with
    | .inl j => h (fun k ↦ x (β (.inl k))) j
    | .inr b => x (β (.inr b))) = _
  rw [β.symm_apply_apply]

private theorem onBlock_symm_inr (β : Block ≃ ℕ) (h : Q ≃ₜ Q) (x : Q) (b : ℕ ⊕ Unit) :
    (onBlock β h).symm x (β (.inr b)) = x (β (.inr b)) := by
  change (match β.symm (β (.inr b)) with
    | .inl j => h.symm (fun k ↦ x (β (.inl k))) j
    | .inr b => x (β (.inr b))) = _
  rw [β.symm_apply_apply]

/-- The subgroup contains a homeomorphism which acts as `h` on the first block. -/
private theorem exists_approx {N : Subgroup (Q ≃ₜ Q)} (hN : N.Normal) {n₀ : Q ≃ₜ Q}
    (h₀ : n₀ ∈ N) (hne : n₀ ≠ 1) (h : Q ≃ₜ Q) (β : Block ≃ ℕ) :
    ∃ k ∈ N, ∀ x j, k x (β (.inl j)) = h (fun i ↦ x (β (.inl i))) j := by
  obtain ⟨R, hR, hRx⟩ := exists_exchange hN h₀ hne β
  let a := onBlock β h
  refine ⟨a * R * a⁻¹ * R⁻¹, N.mul_mem (hN.conj_mem _ hR a) (N.inv_mem hR), fun x j ↦ ?_⟩
  change a (R (a.symm (R.symm x))) (β (.inl j)) = _
  rw [onBlock_inl]
  refine congrFun (congrArg h (funext fun i ↦ ?_)) j
  rw [hRx, onBlock_symm_inr, ← hRx, R.apply_symm_apply]

/-- A homeomorphism which is approximated on finitely many coordinates is a limit. -/
private theorem tendsto_of_approx {h : Q ≃ₜ Q} {β : ℕ → Block ≃ ℕ}
    (hβ : ∀ n, ∀ j < n, β n (.inl j) = j) {k : ℕ → Q ≃ₜ Q}
    (hk : ∀ n x j, k n x (β n (.inl j)) = h (fun i ↦ x (β n (.inl i))) j) :
    Tendsto k atTop (@nhds _ RecentProgress3Part2.hilbertCubeHomeoTopology h) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_iff_tendstoUniformly,
    tendstoUniformly_iff_tendsto, Pi.uniformity, tendsto_iInf]
  intro j
  rw [tendsto_comap_iff]
  have hlt (i : ℕ) : ∀ᶠ q : ℕ × Q in atTop ×ˢ ⊤, i < q.1 :=
    tendsto_fst.eventually (eventually_gt_atTop i)
  have h1 : Tendsto (fun q : ℕ × Q ↦ (q.2, fun i ↦ q.2 (β q.1 (.inl i)))) (atTop ×ˢ ⊤) (𝓤 Q) := by
    rw [Pi.uniformity, tendsto_iInf]
    intro i
    rw [tendsto_comap_iff]
    refine (tendsto_diag_uniformity (fun q : ℕ × Q ↦ q.2 i) _).congr' ?_
    filter_upwards [hlt i] with q hq
    simp only [Function.comp_apply, hβ q.1 i hq]
  have h2 : UniformContinuous fun x ↦ h x j :=
    CompactSpace.uniformContinuous_of_continuous ((continuous_apply j).comp h.continuous)
  refine (Tendsto.comp h2 h1).congr' ?_
  filter_upwards [hlt j] with q hq
  have h3 := hk q.1 q.2 j
  rw [hβ q.1 j hq] at h3
  exact Prod.ext rfl h3.symm

/-- **TBE-OP-0837**, positive answer. -/
theorem op0837 :
    RecentProgress3Part2.GlasnerMegrelishviliHomeoHilbertCubeTopologicallySimple := by
  intro N hcl hone hmul hinv hconj ⟨n₀, h₀, hne⟩
  let N' : Subgroup (Q ≃ₜ Q) :=
    { carrier := N
      mul_mem' := fun {a b} ha hb ↦ hmul b hb a ha
      one_mem' := hone
      inv_mem' := fun {a} ha ↦ hinv a ha }
  have hN' : N'.Normal := ⟨fun n hn g ↦ hconj g n hn⟩
  refine eq_univ_of_forall fun h ↦ ?_
  choose β hβ using exists_block
  choose k hk hkx using fun n ↦ exists_approx hN' (n₀ := n₀) h₀ hne h (β n)
  let := RecentProgress3Part2.hilbertCubeHomeoTopology
  exact hcl.mem_of_tendsto (tendsto_of_approx hβ hkx) (.of_forall hk)

end TopologyByExample.OpenProblems.Resolved.SimpleHomeo

end
