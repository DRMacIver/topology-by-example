/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Sequences in the cone over the Cantor set

Let `K ⊆ ℝ × ℝ^ℕ` be the cone `{s • (1, c) : s ≥ 0, c ∈ {0,1}^ℕ}` over the Cantor set, with apex
`0`. Positive scalings and the maps flipping chosen coordinates `v n ↦ s - v n` are linear
homeomorphisms of `K` fixing the apex, and they move any point other than the apex to any other.

Let `X ⊆ K^ℕ` be the set of sequences with infinitely many apex coordinates and infinitely many
other coordinates.

* `X` is homogeneous: a permutation of the coordinates matches the two apex patterns, and then
  coordinatewise homeomorphisms of `K` fixing the apex finish the job.
* `X` is contractible: during the time interval `[1 - 2⁻ⁿ, 1 - 2⁻ⁿ⁻¹]` move coordinate `n`
  linearly to the apex and then out to its target. Before time `1` only finitely many
  coordinates have moved, so the path stays in `X`.
* `X` is not locally path-connected: near a sequence whose first coordinate is `(1, 0)`, every
  neighbourhood contains sequences whose first coordinate is `(1, eₘ)` for large `m`, while
  along a path keeping the first coordinate off the apex the `m`-th Cantor digit cannot change.

The declarations are in the namespace `TopologyByExample.ConeSeq`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.ConeSeq

/-- The ambient space of the cone. -/
abbrev E := ℝ × (ℕ → ℝ)

/-- The cone over the Cantor set with apex at the origin. -/
def K : Set E := {p | 0 ≤ p.1 ∧ ∀ n, p.2 n = 0 ∨ p.2 n = p.1}

/-- Points of the cone. -/
abbrev Pt := ↥K

/-- The apex lies in the cone. -/
theorem zero_mem : (0 : E) ∈ K := ⟨le_rfl, fun _ ↦ Or.inl rfl⟩

/-- The apex of the cone. -/
def apex : Pt := ⟨0, zero_mem⟩

/-- The cone is closed under nonnegative scalings. -/
theorem smul_mem {c : ℝ} (hc : 0 ≤ c) {p : E} (hp : p ∈ K) : c • p ∈ K := by
  refine ⟨by simpa using mul_nonneg hc hp.1, fun n ↦ ?_⟩
  rcases hp.2 n with h | h
  · left
    simp [h]
  · right
    simp [h]

/-- A point of the cone is the apex exactly when its height is zero. -/
theorem eq_apex_iff (p : Pt) : p = apex ↔ (p : E).1 = 0 := by
  constructor
  · rintro rfl
    rfl
  · intro h
    refine Subtype.ext (Prod.ext h (funext fun n ↦ ?_))
    rcases p.property.2 n with h' | h'
    · exact h'
    · exact h'.trans h

/-- Points other than the apex have positive height. -/
theorem pos_of_ne {p : Pt} (hp : p ≠ apex) : 0 < (p : E).1 :=
  lt_of_le_of_ne p.property.1 fun h ↦ hp ((eq_apex_iff p).mpr h.symm)

/-- A homeomorphism of the cone from mutually inverse continuous self-maps of the ambient space
preserving the cone. -/
def homeo (f g : E → E) (hf : Continuous f) (hg : Continuous g) (hfK : ∀ p ∈ K, f p ∈ K)
    (hgK : ∀ p ∈ K, g p ∈ K) (hgf : ∀ p, g (f p) = p) (hfg : ∀ p, f (g p) = p) :
    Pt ≃ₜ Pt where
  toFun p := ⟨f p, hfK p p.property⟩
  invFun p := ⟨g p, hgK p p.property⟩
  left_inv p := Subtype.ext (hgf p)
  right_inv p := Subtype.ext (hfg p)
  continuous_toFun := (hf.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (hg.comp continuous_subtypeVal).subtype_mk _

/-- Flip the coordinates selected by `d`. -/
def flip (d : ℕ → Bool) (p : E) : E := (p.1, fun n ↦ bif d n then p.1 - p.2 n else p.2 n)

/-- Flipping is continuous. -/
theorem continuous_flip (d : ℕ → Bool) : Continuous (flip d) := by
  refine continuous_fst.prodMk (continuous_pi fun n ↦ ?_)
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;>
    simp only [h, Bool.cond_true, Bool.cond_false]
  · exact continuous_fst.sub ((continuous_apply n).comp continuous_snd)
  · exact (continuous_apply n).comp continuous_snd

/-- Flipping twice is the identity. -/
theorem flip_flip (d : ℕ → Bool) (p : E) : flip d (flip d p) = p := by
  refine Prod.ext rfl (funext fun n ↦ ?_)
  simp only [flip]
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;> simp [h]

/-- Flipping preserves the cone. -/
theorem flip_mem (d : ℕ → Bool) {p : E} (hp : p ∈ K) : flip d p ∈ K := by
  refine ⟨hp.1, fun n ↦ ?_⟩
  simp only [flip]
  rcases Bool.eq_false_or_eq_true (d n) with h | h <;>
    simp only [h, Bool.cond_true, Bool.cond_false]
  · rcases hp.2 n with h' | h' <;> simp [h']
  · exact hp.2 n

/-- Any point other than the apex can be moved to any other by a homeomorphism fixing the
apex. -/
theorem exists_move {p q : Pt} (hp : p ≠ apex) (hq : q ≠ apex) :
    ∃ h : Pt ≃ₜ Pt, h p = q ∧ h apex = apex := by
  have hp0 := pos_of_ne hp
  have hq0 := pos_of_ne hq
  set l := (q : E).1 / (p : E).1 with hl
  have hl0 : 0 < l := div_pos hq0 hp0
  let d : ℕ → Bool := fun n ↦ decide (l * (p : E).2 n ≠ (q : E).2 n)
  refine ⟨homeo (fun x ↦ flip d (l • x)) (fun x ↦ l⁻¹ • flip d x)
    ((continuous_flip d).comp (continuous_const_smul l))
    ((continuous_flip d).const_smul l⁻¹)
    (fun x hx ↦ flip_mem d (smul_mem hl0.le hx))
    (fun x hx ↦ smul_mem (inv_nonneg.mpr hl0.le) (flip_mem d hx))
    (fun x ↦ by simp only [flip_flip, inv_smul_smul₀ hl0.ne'])
    (fun x ↦ by simp only [smul_inv_smul₀ hl0.ne', flip_flip]), ?_, ?_⟩
  · have hlp : l * (p : E).1 = (q : E).1 := by rw [hl]; field_simp
    refine Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))
    · change (l • (p : E)).1 = _
      simpa using hlp
    · change (bif d n then (l • (p : E)).1 - (l • (p : E)).2 n else (l • (p : E)).2 n) = _
      simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, hlp]
      by_cases hd : l * (p : E).2 n = (q : E).2 n
      · simp [d, hd]
      · simp only [d, ne_eq, hd, not_false_eq_true, decide_true, Bool.cond_true]
        rcases p.property.2 n with h1 | h1 <;> rcases q.property.2 n with h2 | h2 <;>
          simp only [h1, h2, mul_zero, hlp] at hd ⊢ <;> simp_all
  · refine Subtype.ext ?_
    change flip d (l • (0 : E)) = 0
    refine Prod.ext (by simp [flip]) (funext fun n ↦ ?_)
    simp [flip]

/-- Sequences with infinitely many apex and infinitely many other coordinates. -/
def X : Set (ℕ → Pt) := {z | {n | z n = apex}.Infinite ∧ {n | z n ≠ apex}.Infinite}

/-- The space of the example. -/
abbrev Space := ↥X

/-- Coordinatewise homeomorphisms fixing the apex match two sequences with the same apex
pattern. -/
theorem exists_coord {z w : ℕ → Pt} (hzw : ∀ n, z n = apex ↔ w n = apex) :
    ∃ e : (ℕ → Pt) ≃ₜ (ℕ → Pt), e z = w ∧ ∀ y n, (e y n = apex ↔ y n = apex) := by
  have hmove : ∀ n, ∃ h : Pt ≃ₜ Pt, h (z n) = w n ∧ h apex = apex := fun n ↦ by
    by_cases hz : z n = apex
    · exact ⟨Homeomorph.refl _, by rw [hz, ((hzw n).mp hz)]; rfl, rfl⟩
    · exact exists_move hz fun hw ↦ hz ((hzw n).mpr hw)
  choose h hh using hmove
  refine ⟨Homeomorph.piCongrRight h, funext fun n ↦ (hh n).1, fun y n ↦ ?_⟩
  change h n (y n) = apex ↔ _
  constructor
  · intro e
    exact (h n).injective (e.trans (hh n).2.symm)
  · intro e
    rw [e, (hh n).2]

/-- A permutation of the coordinates. -/
def permHomeo (π : ℕ ≃ ℕ) : (ℕ → Pt) ≃ₜ (ℕ → Pt) where
  toFun z := z ∘ π
  invFun z := z ∘ π.symm
  left_inv z := funext fun n ↦ by simp
  right_inv z := funext fun n ↦ by simp
  continuous_toFun := continuous_pi fun n ↦ continuous_apply (π n)
  continuous_invFun := continuous_pi fun n ↦ continuous_apply (π.symm n)

/-- Two infinite coinfinite sets of naturals are matched by a permutation. -/
theorem exists_perm {A A' : Set ℕ} (hA : A.Infinite) (hAc : Aᶜ.Infinite) (hA' : A'.Infinite)
    (hA'c : A'ᶜ.Infinite) : ∃ π : ℕ ≃ ℕ, ∀ n, π n ∈ A ↔ n ∈ A' := by
  classical
  have := hA.to_subtype
  have := hAc.to_subtype
  have := hA'.to_subtype
  have := hA'c.to_subtype
  obtain ⟨e₁⟩ : Nonempty (A' ≃ A) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 _).trans (Cardinal.mk_eq_aleph0 _).symm)
  obtain ⟨e₂⟩ : Nonempty (↥A'ᶜ ≃ ↥Aᶜ) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 _).trans (Cardinal.mk_eq_aleph0 _).symm)
  refine ⟨((Equiv.sumCompl (· ∈ A')).symm.trans (Equiv.sumCongr e₁ e₂)).trans
    (Equiv.sumCompl (· ∈ A)), fun n ↦ ?_⟩
  by_cases hn : n ∈ A'
  · simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_pos hn, Equiv.sumCongr_apply,
      Sum.map_inl, hn, iff_true]
    exact (e₁ ⟨n, hn⟩).property
  · simp only [Equiv.trans_apply, Equiv.sumCompl_symm_apply_of_neg hn, Equiv.sumCongr_apply,
      Sum.map_inr, hn, iff_false]
    exact (e₂ ⟨n, hn⟩).property

/-- Preimages under a permutation keep infiniteness. -/
theorem infinite_preimage (π : ℕ ≃ ℕ) (S : Set ℕ) : (π ⁻¹' S).Infinite ↔ S.Infinite := by
  rw [← Equiv.image_symm_eq_preimage]
  exact infinite_image_iff π.symm.injective.injOn

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun z w ↦ ?_⟩
  have hcz : {n | z.val n = apex}ᶜ = {n | z.val n ≠ apex} := rfl
  have hcw : {n | w.val n = apex}ᶜ = {n | w.val n ≠ apex} := rfl
  obtain ⟨π, hπ⟩ := exists_perm z.property.1 (hcz ▸ z.property.2) w.property.1 (hcw ▸ w.property.2)
  obtain ⟨e, he, hpat⟩ := exists_coord (z := z.val ∘ π) (w := w.val) fun n ↦ hπ n
  let F := (permHomeo π).trans e
  have hF : ∀ y n, (F y n = apex ↔ y (π n) = apex) := fun y n ↦ hpat _ n
  have hiff : ∀ y, y ∈ X ↔ F y ∈ X := by
    intro y
    have h1 : {n | F y n = apex} = π ⁻¹' {n | y n = apex} := by
      ext n
      exact hF y n
    have h2 : {n | F y n ≠ apex} = π ⁻¹' {n | y n ≠ apex} := by
      ext n
      exact not_congr (hF y n)
    simp only [X, mem_ofPred_eq, h1, h2, infinite_preimage]
  exact ⟨F.subtype hiff, Subtype.ext he⟩

/-- The point of height one at the origin of the Cantor set. -/
def one : Pt := ⟨(1, 0), ⟨zero_le_one, fun _ ↦ Or.inl rfl⟩⟩

/-- The point of height one at the `m`-th unit vector of the Cantor set. -/
def oneAt (m : ℕ) : Pt :=
  ⟨(1, fun n ↦ if n = m then 1 else 0), ⟨zero_le_one, fun n ↦ by by_cases h : n = m <;> simp [h]⟩⟩

/-- The points of height one differ from the apex. -/
theorem ne_apex_of_fst {p : Pt} (h : (p : E).1 = 1) : p ≠ apex := fun he ↦ by
  rw [eq_apex_iff] at he
  rw [he] at h
  exact zero_ne_one h

/-- The sequence alternating between `p` and the apex. -/
def alt (p : Pt) : ℕ → Pt := fun n ↦ if n % 2 = 0 then p else apex

/-- Alternating sequences lie in `X`. -/
theorem alt_mem {p : Pt} (hp : p ≠ apex) : alt p ∈ X := by
  refine ⟨(infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k + 1)
    fun a b h ↦ by simpa using h).mono ?_,
    (infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k) fun a b h ↦ by simpa using h).mono ?_⟩
  · rintro _ ⟨k, rfl⟩
    simp [alt, Nat.add_mod]
  · rintro _ ⟨k, rfl⟩
    simpa [alt] using hp

/-- The base point of the space. -/
def base : Space := ⟨alt one, alt_mem (ne_apex_of_fst rfl)⟩

/-- The space is nonempty. -/
instance : Nonempty Space := ⟨base⟩

/-- The local time of coordinate `n`. -/
def u (n : ℕ) (τ : ℝ) : ℝ := max 0 (min 1 ((τ - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1)))

/-- Local times are continuous. -/
theorem continuous_u (n : ℕ) : Continuous (u n) := by
  unfold u
  fun_prop

/-- At time zero nothing has moved. -/
theorem u_zero (n : ℕ) : u n 0 = 0 := by
  have h : (1 / 2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  have : (0 - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) h2.le
  simp only [u]
  rw [min_eq_right (this.trans zero_le_one), max_eq_left this]

/-- At time one every coordinate has finished. -/
theorem u_one (n : ℕ) : u n 1 = 1 := by
  have : (1 - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) = 2 := by
    rw [sub_sub_cancel, pow_succ, ← mul_assoc, ← mul_pow]
    norm_num
  simp only [u, this]
  norm_num

/-- Before time one only finitely many coordinates have started to move. -/
theorem u_eventually {τ : ℝ} (hτ : τ < 1) : ∃ N, ∀ n ≥ N, u n τ = 0 := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < 1 - τ by linarith)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨N, fun n hn ↦ ?_⟩
  have hp : (1 / 2 : ℝ) ^ n ≤ (1 / 2) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) hn
  have h2 : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  have : (τ - (1 - (1 / 2 : ℝ) ^ n)) * 2 ^ (n + 1) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) h2.le
  simp only [u]
  rw [min_eq_right (this.trans zero_le_one), max_eq_left this]

/-- Move linearly to the apex and then out to the target. -/
def γ (t : ℝ) (p q : E) : E := max 0 (1 - 2 * t) • p + max 0 (2 * t - 1) • q

/-- The motion stays in the cone. -/
theorem γ_mem (t : ℝ) {p q : E} (hp : p ∈ K) (hq : q ∈ K) : γ t p q ∈ K := by
  rcases le_total t (1 / 2) with h | h
  · have h0 : max 0 (2 * t - 1) = 0 := max_eq_left (by linarith)
    simp only [γ, h0, zero_smul, add_zero]
    exact smul_mem (le_max_left _ _) hp
  · have h0 : max 0 (1 - 2 * t) = 0 := max_eq_left (by linarith)
    simp only [γ, h0, zero_smul, zero_add]
    exact smul_mem (le_max_left _ _) hq

/-- The motion starts at the source. -/
theorem γ_zero (p q : E) : γ 0 p q = p := by
  norm_num [γ]

/-- The motion ends at the target. -/
theorem γ_one (p q : E) : γ 1 p q = q := by
  norm_num [γ]

/-- The motion is continuous. -/
theorem continuous_γ : Continuous fun x : ℝ × E × E ↦ γ x.1 x.2.1 x.2.2 := by
  unfold γ
  fun_prop

/-- The contraction at time `τ`. -/
def contr (τ : ℝ) (z w : ℕ → Pt) : ℕ → Pt :=
  fun n ↦ ⟨γ (u n τ) (z n) (w n), γ_mem _ (z n).property (w n).property⟩

/-- The contraction keeps sequences in `X`. -/
theorem contr_mem {τ : ℝ} (hτ : τ ≤ 1) {z w : ℕ → Pt} (hz : z ∈ X) (hw : w ∈ X) :
    contr τ z w ∈ X := by
  rcases hτ.lt_or_eq with hτ | rfl
  · obtain ⟨N, hN⟩ := u_eventually hτ
    have he : ∀ n ≥ N, contr τ z w n = z n := fun n hn ↦ by
      refine Subtype.ext ?_
      change γ (u n τ) _ _ = _
      rw [hN n hn, γ_zero]
    refine ⟨(hz.1.sdiff (finite_lt_nat N)).mono fun n hn ↦ ?_,
      (hz.2.sdiff (finite_lt_nat N)).mono fun n hn ↦ ?_⟩
    · have : N ≤ n := not_lt.mp hn.2
      exact (he n this).trans hn.1
    · have : N ≤ n := not_lt.mp hn.2
      exact fun h ↦ hn.1 ((he n this).symm.trans h)
  · have he : contr 1 z w = w := funext fun n ↦ Subtype.ext (by
      change γ (u n 1) _ _ = _
      rw [u_one, γ_one])
    rw [he]
    exact hw

/-- The contraction of the space to the base point. -/
def contraction : ContinuousMap.Homotopy (ContinuousMap.id Space) (ContinuousMap.const Space base)
    where
  toFun x := ⟨contr x.1 x.2.val base.val, contr_mem x.1.property.2 x.2.property base.property⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun n ↦ Continuous.subtype_mk ?_ _) _
    exact continuous_γ.comp (((continuous_u n).comp (continuous_subtypeVal.comp
      continuous_fst)).prodMk ((continuous_subtypeVal.comp ((continuous_apply n).comp
      (continuous_subtypeVal.comp continuous_snd))).prodMk continuous_const))
  map_zero_left z := by
    refine Subtype.ext (funext fun n ↦ Subtype.ext ?_)
    change γ (u n 0) _ _ = _
    rw [u_zero, γ_zero]
    rfl
  map_one_left z := by
    refine Subtype.ext (funext fun n ↦ Subtype.ext ?_)
    change γ (u n 1) _ _ = _
    rw [u_one, γ_one]
    rfl

/-- The space is contractible. -/
theorem contractibleSpace : ContractibleSpace Space := by
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨base, ⟨contraction⟩⟩

/-- The sequences alternating between `oneAt m` and the apex converge to `base`. -/
theorem tendsto_alt : Tendsto (fun m ↦ (⟨alt (oneAt m), alt_mem (ne_apex_of_fst rfl)⟩ : Space))
    atTop (𝓝 base) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun n ↦ ?_)
  by_cases hn : n % 2 = 0
  · simp only [alt, hn, ↓reduceIte, base]
    refine tendsto_subtype_rng.mpr (Prod.tendsto_iff _ _ |>.mpr ⟨tendsto_const_nhds,
      tendsto_pi_nhds.mpr fun k ↦ ?_⟩)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with m hm
    simp [one, oneAt, hm.ne]
  · simp only [alt, hn, ↓reduceIte, base]
    exact tendsto_const_nhds

/-- The space is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace Space := by
  intro hlpc
  let W : Set Space := {y | 0 < ((y.val 0 : Pt) : E).1}
  have hWo : IsOpen W := isOpen_lt continuous_const
    (continuous_fst.comp (continuous_subtypeVal.comp ((continuous_apply 0).comp
      continuous_subtypeVal)))
  have hbW : base ∈ W := by
    change (0 : ℝ) < ((alt one 0 : Pt) : E).1
    simp [alt, one]
  obtain ⟨V, ⟨hVn, hVpc⟩, hVW⟩ := (hlpc.path_connected_basis base).mem_iff.mp
    (hWo.mem_nhds hbW)
  obtain ⟨m, hm⟩ := (tendsto_alt.eventually hVn).exists
  obtain ⟨γp, hγp⟩ := hVpc.joinedIn base (mem_of_mem_nhds hVn) _ hm
  let f : I → ℝ := fun t ↦ ((γp t).val 0 : E).2 m - ((γp t).val 0 : E).1 / 2
  have hf : Continuous f := by
    have hc : Continuous fun t ↦ ((γp t).val 0 : E) :=
      continuous_subtypeVal.comp ((continuous_apply 0).comp
        (continuous_subtypeVal.comp γp.continuous))
    exact ((continuous_apply m).comp (continuous_snd.comp hc)).sub
      ((continuous_fst.comp hc).div_const 2)
  have hf0 : f 0 < 0 := by
    simp only [f, Path.source]
    simp [base, alt, one]
  have hf1 : 0 < f 1 := by
    simp only [f, Path.target]
    norm_num [alt, oneAt]
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hf ⟨hf0.le, hf1.le⟩
  have htW : γp t ∈ W := hVW (hγp t)
  have hs : 0 < ((γp t).val 0 : E).1 := htW
  simp only [f] at ht
  rcases ((γp t).val 0).property.2 m with h | h <;> rw [h] at ht <;> linarith

end TopologyByExample.ConeSeq
