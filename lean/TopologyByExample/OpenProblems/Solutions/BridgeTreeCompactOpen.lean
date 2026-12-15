/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterRudinBouquetCompactOpen
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles

/-!
# Compact-open inversion fails on the ultrafilter bridge trees

The ultrafilter bridge tree `T(B)` over a space `B` is built from countably many apexes, a
copy of `B`, and fresh copies of the ultrafilter bridge attached at every vertex. The bridge is
the union of countably many rows, each a copy of the parameter space `Z` of the punctured
Knaster–Kuratowski fan, approaching one lower point along a free ultrafilter. Its lower point is
glued to the vertex and the marked points `topPt n` of the rows to the apexes; every other point
is a new vertex carrying its own bridges.

**Relabelling.** A homeomorphism `σ` of the bridge fixing its lower point and all marked points
acts on `T(B)` by applying `σ` to the bridge at the root `apex 0` and carrying the subtree above
each of its points along with the same addresses. This is a homeomorphism of `T(B)`, since `T(B)`
has the final topology for the seed and the bridges.

**Hotels.** As for the Knaster–Kuratowski bouquets
(`TopologyByExample.OpenProblems.Solutions.KnasterRudinBouquetCompactOpen`), an endpoint-preserving
similarity `t ↦ 3⁻ᵏ (t + 2) / 9` of the Cantor set gives a homeomorphism of two rows `a` and `b`.
It shrinks the legs of row `a` over a small clopen cylinder, which frees the legs over a
subcylinder containing `3⁻ᵏ / 4`; these are filled from row `b`, whose legs are stretched. Heights
are kept and points move by less than `3⁻ᵏ`.

**Why a compact witness is needed.** A relabelling sends the subtree above a point to the subtree
above its image. The strict subtree above a vertex `x` is open, so the compact-open condition
"send a given point of it into it" forces `x` to stay fixed. A single vertex can therefore never
witness the discontinuity of inversion. The witness is instead the compact set `K₀` of vertices
over the points `(3⁻ᵏ / 4, y₀)` of row `a`, `k ∈ ℕ`, together with their limit `(0, y₀)`, where
`y₀` is an irrational height; the open set is the union of the subtrees above row `a`.

**The argument.** A compact set of `T(B)` meets the ordinary points of only finitely many
bridges. So it meets the subtrees above only finitely many vertices of the root bridge, whose
legs the hotel must avoid. It meets only finitely many rows of the root bridge near the legs
close to `0`, and row `a` in a compact piece there. Choosing `b` outside these rows and `k` large,
the relabelled hotel satisfies any finitely many compact-open conditions satisfied by the
identity, while its inverse moves the vertex over `(3⁻ᵏ / 4, y₀)` of row `a` to row `b`. So
inversion is discontinuous for every base space `B`
(`TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion.not_compactOpenHomeoGroup`), which
answers TBE-OP-5945 to TBE-OP-5958. The argument is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion

open KnasterKuratowski KnasterBouquetInversion

/-! ### Hotels on the parameter space of the fan -/

/-- The parameter space of the punctured fan, which is the fibre of the bridge. -/
abbrev Z := BiconnectedBridge.Z

/-- Data for a hotel over the Cantor cylinder `[β, β + α]`: a similarity of the Cantor set with
a gap just to the left of its image. -/
structure Cyl (α β : ℝ) : Prop where
  sim : IsCantorSim α β
  gapLeft : ∀ s ∈ Ioo (β - α) β, s ∉ cantorSet

namespace Cyl

variable {α β : ℝ}

theorem gap13 (H : Cyl α β) : ∀ s ∈ Ioo (β + α / 3) (β + 2 * α / 3), s ∉ cantorSet := by
  have := H.sim.gap (a := 1 / 3) (b := 2 / 3) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo h)
  intro s hs
  exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩

theorem gap19 (H : Cyl α β) : ∀ s ∈ Ioo (β + α / 9) (β + 2 * α / 9), s ∉ cantorSet := by
  have := H.sim.gap (a := 1 / 9) (b := 2 / 9) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo' h)
  intro s hs
  exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩

end Cyl

/-- The points of the fan whose legs lie over `[a, b]`. -/
def region (a b : ℝ) : Set Z := {z | z.val.1 ∈ Icc a b}

theorem isClopen_region {a' a b b' : ℝ} (ha : a' < a) (hb : b < b')
    (hga : ∀ s ∈ Ioo a' a, s ∉ cantorSet) (hgb : ∀ s ∈ Ioo b b', s ∉ cantorSet) :
    IsClopen (region a b) := by
  have hc : Continuous fun z : Z ↦ z.val.1 := continuous_fst.comp continuous_subtypeVal
  refine ⟨isClosed_Icc.preimage hc, ?_⟩
  have : region a b = (fun z : Z ↦ z.val.1) ⁻¹' Ioo a' b' := by
    ext z
    have hz := z.property.1
    simp only [region, mem_preimage, mem_Icc, mem_Ioo]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨by linarith, by linarith⟩
    · rintro ⟨h1, h2⟩
      exact ⟨not_lt.1 fun h ↦ hga _ ⟨h1, h⟩ hz, not_lt.1 fun h ↦ hgb _ ⟨h, h2⟩ hz⟩
  rw [this]
  exact isOpen_Ioo.preimage hc

open scoped Classical in
/-- Move the legs over `[a, b]` by `f`, keeping heights; other points are fixed. -/
def mv (f : ℝ → ℝ) (a b : ℝ) (z : Z) : Z :=
  if h : z.val.1 ∈ Icc a b ∧ (f z.val.1, z.val.2) ∈ params then ⟨_, h.2⟩ else z

theorem mv_of_not_mem {f : ℝ → ℝ} {a b : ℝ} {z : Z} (hz : z ∉ region a b) : mv f a b z = z := by
  rw [mv, dite_eq_right fun h ↦ hz h.1]

theorem val_mv_of_mem {f : ℝ → ℝ} {a b : ℝ} {z : Z} (hz : z ∈ region a b)
    (hq : (f z.val.1, z.val.2) ∈ params) : (mv f a b z).val = (f z.val.1, z.val.2) := by
  rw [mv, dite_eq_left ⟨hz, hq⟩]

theorem continuous_mv {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ} (hR : IsClopen (region a b))
    (hok : ∀ z ∈ region a b, (f z.val.1, z.val.2) ∈ params) : Continuous (mv f a b) := by
  refine IsInducing.subtypeVal.continuous_iff.2 ?_
  classical
  have heq : (fun z : Z ↦ (mv f a b z).val) = fun z ↦
      if z ∈ region a b then (f z.val.1, z.val.2) else z.val := by
    funext z
    split_ifs with hz
    · exact val_mv_of_mem hz (hok z hz)
    · rw [mv_of_not_mem hz]
  change Continuous fun z : Z ↦ (mv f a b z).val
  rw [heq]
  refine Continuous.if (fun z hz ↦ ?_) ?_ continuous_subtypeVal
  · rw [show {x | x ∈ region a b} = region a b from rfl, hR.frontier_eq] at hz
    exact hz.elim
  · exact (hf.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_snd.comp continuous_subtypeVal)

namespace Cyl

variable {α β : ℝ}

/-- Shrink the legs towards `β` by a factor `3`. -/
def shrink (β c : ℝ) : ℝ := β + (c - β) / 3

/-- Stretch the legs away from `β` by a factor `3`. -/
def stretch (β c : ℝ) : ℝ := β + 3 * (c - β)

/-- Shrink the legs of the cylinder `big`. -/
def lam (α β : ℝ) : Z → Z := mv (shrink β) β (β + α / 3)

/-- Stretch the legs of the cylinder `inner`. -/
def rho (α β : ℝ) : Z → Z := mv (stretch β) β (β + α / 9)

/-- The legs moved by the hotel. -/
abbrev big (α β : ℝ) : Set Z := region β (β + α / 3)

/-- The image of `big` under shrinking. -/
abbrev inner (α β : ℝ) : Set Z := region β (β + α / 9)

/-- The legs vacated by shrinking. -/
abbrev vac (α β : ℝ) : Set Z := region (β + 2 * α / 9) (β + α / 3)

theorem isClopen_big (H : Cyl α β) : IsClopen (big α β) :=
  isClopen_region (by linarith [H.sim.1]) (by linarith [H.sim.1]) (fun s hs ↦ H.gapLeft s hs)
    H.gap13

theorem isClopen_inner (H : Cyl α β) : IsClopen (inner α β) :=
  isClopen_region (by linarith [H.sim.1]) (by linarith [H.sim.1]) (fun s hs ↦ H.gapLeft s hs)
    H.gap19

theorem isClopen_vac (H : Cyl α β) : IsClopen (vac α β) :=
  isClopen_region (by linarith [H.sim.1]) (by linarith [H.sim.1]) H.gap19 H.gap13

theorem ok_lam (H : Cyl α β) (z : Z) (hz : z ∈ big α β) :
    (shrink β z.val.1, z.val.2) ∈ params :=
  mem_params_of_sameLeg (sameLeg_shrink H.sim hz) z.property

theorem ok_rho (H : Cyl α β) (z : Z) (hz : z ∈ inner α β) :
    (stretch β z.val.1, z.val.2) ∈ params :=
  mem_params_of_sameLeg (sameLeg_stretch H.sim hz) z.property

theorem val_lam (H : Cyl α β) {z : Z} (hz : z ∈ big α β) :
    (lam α β z).val = (shrink β z.val.1, z.val.2) :=
  val_mv_of_mem hz (H.ok_lam z hz)

theorem val_rho (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) :
    (rho α β z).val = (stretch β z.val.1, z.val.2) :=
  val_mv_of_mem hz (H.ok_rho z hz)

theorem lam_mem (H : Cyl α β) {z : Z} (hz : z ∈ big α β) : lam α β z ∈ inner α β := by
  change (lam α β z).val.1 ∈ Icc β (β + α / 9)
  rw [H.val_lam hz]
  simp only [shrink]
  constructor <;> linarith [hz.1, hz.2]

theorem rho_mem (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) : rho α β z ∈ big α β := by
  change (rho α β z).val.1 ∈ Icc β (β + α / 3)
  rw [H.val_rho hz]
  simp only [stretch]
  constructor <;> linarith [hz.1, hz.2]

theorem rho_lam (H : Cyl α β) {z : Z} (hz : z ∈ big α β) : rho α β (lam α β z) = z := by
  apply Subtype.ext
  rw [H.val_rho (H.lam_mem hz), H.val_lam hz]
  simp only [shrink, stretch]
  exact Prod.ext (by ring) rfl

theorem lam_rho (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) : lam α β (rho α β z) = z := by
  apply Subtype.ext
  rw [H.val_lam (H.rho_mem hz), H.val_rho hz]
  simp only [shrink, stretch]
  exact Prod.ext (by ring) rfl

theorem lam_of_not_mem {z : Z} (hz : z ∉ big α β) : lam α β z = z := mv_of_not_mem hz

theorem rho_of_not_mem {z : Z} (hz : z ∉ inner α β) : rho α β z = z := mv_of_not_mem hz

theorem mem_big_iff (H : Cyl α β) {z : Z} : z ∈ big α β ↔ z ∈ inner α β ∨ z ∈ vac α β := by
  constructor
  · intro h
    by_cases h1 : z.val.1 ≤ β + α / 9
    · exact Or.inl ⟨h.1, h1⟩
    · refine Or.inr ⟨not_lt.1 fun h2 ↦ H.gap19 _ ⟨not_le.1 h1, h2⟩ z.property.1, h.2⟩
  · rintro (h | h)
    · exact ⟨h.1, by linarith [h.2, H.sim.1]⟩
    · exact ⟨by linarith [h.1, H.sim.1], h.2⟩

theorem not_mem_vac_of_mem_inner (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) :
    z ∉ vac α β := by
  intro h
  have h1 : z.val.1 ≤ β + α / 9 := hz.2
  have h2 : β + 2 * α / 9 ≤ z.val.1 := h.1
  linarith [H.sim.1]

theorem continuous_lam (H : Cyl α β) : Continuous (lam α β) :=
  continuous_mv (by unfold shrink; fun_prop) H.isClopen_big H.ok_lam

theorem continuous_rho (H : Cyl α β) : Continuous (rho α β) :=
  continuous_mv (by unfold stretch; fun_prop) H.isClopen_inner H.ok_rho

theorem dist_lam_le (H : Cyl α β) (z : Z) : dist (lam α β z) z ≤ α := by
  by_cases hz : z ∈ big α β
  · rw [Subtype.dist_eq, H.val_lam hz, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self,
      abs_zero]
    refine max_le ?_ H.sim.1.le
    simp only [shrink]
    rw [abs_le]
    constructor <;> linarith [hz.1, hz.2, H.sim.1]
  · rw [lam_of_not_mem hz, dist_self]
    exact H.sim.1.le

/-- Exchange the two copies. -/
def swap (p : Bool × Z) : Bool × Z := (!p.1, p.2)

theorem continuous_swap : Continuous swap :=
  ((continuous_of_discreteTopology (f := fun b : Bool ↦ !b)).comp continuous_fst).prodMk
    continuous_snd

open scoped Classical in
/-- The hotel on two copies of the fan, tagged `true` and `false`. -/
def toFun (α β : ℝ) (p : Bool × Z) : Bool × Z :=
  if p.1 then (true, lam α β p.2) else if p.2 ∈ vac α β then (true, p.2) else (false, rho α β p.2)

theorem toFun_true (z : Z) : toFun α β (true, z) = (true, lam α β z) := by
  simp [toFun]

open scoped Classical in
theorem toFun_false (z : Z) : toFun α β (false, z) =
    if z ∈ vac α β then (true, z) else (false, rho α β z) := by
  simp [toFun]

open scoped Classical in
theorem toFun_swap_toFun_swap (H : Cyl α β) (p : Bool × Z) :
    toFun α β (swap (toFun α β (swap p))) = p := by
  obtain ⟨b, w⟩ := p
  cases b with
  | true =>
    simp only [swap, Bool.not_true, toFun_false]
    by_cases hw : w ∈ vac α β
    · rw [ite_eq_left hw]
      simp [toFun_false, hw]
    · rw [ite_eq_right hw]
      simp only [Bool.not_false, toFun_true]
      by_cases hi : w ∈ inner α β
      · rw [H.lam_rho hi]
      · have hb : w ∉ big α β := fun h ↦ (H.mem_big_iff.1 h).elim hi hw
        rw [rho_of_not_mem hi, lam_of_not_mem hb]
  | false =>
    simp only [swap, Bool.not_false, toFun_true, Bool.not_true, toFun_false]
    by_cases hb : w ∈ big α β
    · rw [ite_eq_right (H.not_mem_vac_of_mem_inner (H.lam_mem hb)), H.rho_lam hb]
    · rw [lam_of_not_mem hb, ite_eq_right fun h ↦ hb (H.mem_big_iff.2 (Or.inr h)),
        rho_of_not_mem fun h ↦ hb (H.mem_big_iff.2 (Or.inl h))]

open scoped Classical in
theorem continuous_toFun (H : Cyl α β) : Continuous (toFun α β) := by
  refine continuous_prod_of_discrete_left.2 fun b ↦ ?_
  cases b with
  | true =>
    simp only [toFun_true]
    exact continuous_const.prodMk H.continuous_lam
  | false =>
    simp only [toFun_false]
    refine Continuous.if (fun z hz ↦ ?_) (continuous_const.prodMk continuous_id)
      (continuous_const.prodMk H.continuous_rho)
    rw [show {x | x ∈ vac α β} = vac α β from rfl, H.isClopen_vac.frontier_eq] at hz
    exact hz.elim

/-- The hotel, as a homeomorphism of two copies of the fan. -/
def homeo (H : Cyl α β) : Bool × Z ≃ₜ Bool × Z where
  toFun := toFun α β
  invFun := swap ∘ toFun α β ∘ swap
  left_inv p := by
    have h := H.toFun_swap_toFun_swap (swap p)
    simp only [Function.comp_apply]
    have hs : ∀ q, swap (swap q) = q := fun q ↦ by simp [swap]
    rw [hs] at h
    rw [h, hs]
  right_inv p := H.toFun_swap_toFun_swap p
  continuous_toFun := H.continuous_toFun
  continuous_invFun :=
    continuous_swap.comp (H.continuous_toFun.comp continuous_swap)

theorem homeo_of_not_mem (H : Cyl α β) {p : Bool × Z} (hp : p.2 ∉ big α β) :
    H.homeo p = p := by
  classical
  obtain ⟨c, z⟩ := p
  change toFun α β (c, z) = (c, z)
  cases c with
  | true => rw [toFun_true, lam_of_not_mem hp]
  | false =>
    rw [toFun_false, ite_eq_right fun h ↦ hp (H.mem_big_iff.2 (Or.inr h)),
      rho_of_not_mem fun h ↦ hp (H.mem_big_iff.2 (Or.inl h))]

theorem homeo_true (H : Cyl α β) (z : Z) : H.homeo (true, z) = (true, lam α β z) :=
  toFun_true z

theorem homeo_symm_true (H : Cyl α β) {z : Z} (hz : z ∈ vac α β) :
    H.homeo.symm (true, z) = (false, z) := by
  classical
  change swap (toFun α β (swap (true, z))) = (false, z)
  simp only [swap, Bool.not_true, toFun_false, ite_eq_left hz, Bool.not_true]

theorem homeo_false_of_mem (H : Cyl α β) {z : Z} (hz : z ∈ big α β) :
    (H.homeo (false, z)).2 ∈ big α β := by
  classical
  change (toFun α β (false, z)).2 ∈ big α β
  rw [toFun_false]
  split_ifs with hv
  · exact hz
  · exact H.rho_mem (((H.mem_big_iff).1 hz).resolve_right hv)

end Cyl

/-! ### Two rows of the bridge -/

open BiconnectedBridge (Space slice row neg topPt)

/-- The rows `a` (tag `true`) and `b` (tag `false`) of the bridge. -/
def emb (a b : ℕ) (p : Bool × Z) : Space := slice (cond p.1 a b) p.2

theorem continuous_emb (a b : ℕ) : Continuous (emb a b) :=
  continuous_prod_of_discrete_left.2 fun c ↦ BiconnectedBridge.continuous_slice (cond c a b)

theorem eq_slice_of_mem_row {x : Space} {n : ℕ} (hx : x ∈ row n) : x = slice n x.val.1 :=
  Subtype.ext (Prod.ext rfl hx)

theorem slice_mem_row_iff {n m : ℕ} {z : Z} : slice n z ∈ row m ↔ n = m :=
  UltrafilterCorkscrew.UltrafilterNat.ofNat_injective.eq_iff

open scoped Classical in
/-- Apply `Θ` to the rows `a` and `b`, and fix every other point. -/
def onRows (Θ : Bool × Z → Bool × Z) (a b : ℕ) (x : Space) : Space :=
  if x ∈ row a then emb a b (Θ (true, x.val.1))
  else if x ∈ row b then emb a b (Θ (false, x.val.1)) else x

variable {Θ : Bool × Z → Bool × Z} {a b : ℕ}

theorem onRows_emb (hab : a ≠ b) (p : Bool × Z) : onRows Θ a b (emb a b p) = emb a b (Θ p) := by
  obtain ⟨c, z⟩ := p
  cases c with
  | true =>
    change onRows Θ a b (slice a z) = _
    rw [onRows, ite_eq_left (slice_mem_row_iff.2 rfl)]
    rfl
  | false =>
    change onRows Θ a b (slice b z) = _
    rw [onRows, ite_eq_right (fun h ↦ hab (slice_mem_row_iff.1 h).symm),
      ite_eq_left (slice_mem_row_iff.2 rfl)]
    rfl

theorem onRows_of_not_mem {x : Space} (ha : x ∉ row a) (hb : x ∉ row b) : onRows Θ a b x = x := by
  rw [onRows, ite_eq_right ha, ite_eq_right hb]

theorem onRows_cases (hab : a ≠ b) (x : Space) :
    (∃ p, x = emb a b p ∧ onRows Θ a b x = emb a b (Θ p)) ∨
      (x ∉ row a ∧ x ∉ row b ∧ onRows Θ a b x = x) := by
  by_cases ha : x ∈ row a
  · have hx : x = emb a b (true, x.val.1) := eq_slice_of_mem_row ha
    exact Or.inl ⟨_, hx, by rw [hx, onRows_emb hab]; rfl⟩
  · by_cases hb : x ∈ row b
    · have hx : x = emb a b (false, x.val.1) := eq_slice_of_mem_row hb
      exact Or.inl ⟨_, hx, by rw [hx, onRows_emb hab]; rfl⟩
    · exact Or.inr ⟨ha, hb, onRows_of_not_mem ha hb⟩

theorem continuous_onRows (hΘ : Continuous Θ) : Continuous (onRows Θ a b) := by
  classical
  have hz : Continuous fun x : Space ↦ x.val.1 := continuous_fst.comp continuous_subtypeVal
  have hfr : ∀ n, frontier {x : Space | x ∈ row n} = ∅ := fun n ↦
    (BiconnectedBridge.isClopen_row n).frontier_eq
  refine Continuous.if (fun x hx ↦ ?_) ((continuous_emb a b).comp
    (hΘ.comp (continuous_const.prodMk hz))) (Continuous.if (fun x hx ↦ ?_)
      ((continuous_emb a b).comp (hΘ.comp (continuous_const.prodMk hz))) continuous_id)
  · rw [hfr] at hx; exact hx.elim
  · rw [hfr] at hx; exact hx.elim

/-- A homeomorphism of the bridge fixing the lower point and every marked point. -/
structure PortHomeo where
  /-- The underlying homeomorphism. -/
  toHomeo : Space ≃ₜ Space
  map_neg : toHomeo neg = neg
  map_topPt : ∀ n, toHomeo (topPt n) = topPt n

/-- A homeomorphism of two rows fixing the two marked points gives a port homeomorphism. -/
def rowHomeo (Θ : Bool × Z ≃ₜ Bool × Z) (hab : a ≠ b)
    (hq : ∀ c, Θ (c, BiconnectedBridge.q) = (c, BiconnectedBridge.q)) : PortHomeo :=
  have key : ∀ (Ψ : Bool × Z ≃ₜ Bool × Z) x, onRows Ψ a b (onRows Ψ.symm a b x) = x := by
    intro Ψ x
    rcases onRows_cases (Θ := Ψ.symm) hab x with ⟨p, rfl, h⟩ | ⟨ha, hb, h⟩
    · rw [h, onRows_emb hab, Ψ.apply_symm_apply]
    · rw [h, onRows_of_not_mem ha hb]
  { toHomeo :=
      { toFun := onRows Θ a b
        invFun := onRows Θ.symm a b
        left_inv := fun x ↦ by simpa using key Θ.symm x
        right_inv := key Θ
        continuous_toFun := continuous_onRows Θ.continuous
        continuous_invFun := continuous_onRows Θ.symm.continuous }
    map_neg := onRows_of_not_mem (BiconnectedBridge.neg_notMem_row a)
      (BiconnectedBridge.neg_notMem_row b)
    map_topPt := fun n ↦ by
      change onRows Θ a b (topPt n) = topPt n
      by_cases ha : n = a
      · subst ha
        exact (onRows_emb (Θ := Θ) hab (true, BiconnectedBridge.q)).trans
          (congrArg (emb _ _) (hq true))
      · by_cases hb : n = b
        · subst hb
          exact (onRows_emb (Θ := Θ) hab (false, BiconnectedBridge.q)).trans
            (congrArg (emb _ _) (hq false))
        · exact onRows_of_not_mem (fun h ↦ ha (slice_mem_row_iff.1 h))
            (fun h ↦ hb (slice_mem_row_iff.1 h)) }

theorem rowHomeo_apply (Θ : Bool × Z ≃ₜ Bool × Z) (hab : a ≠ b) (hq) (x : Space) :
    (rowHomeo Θ hab hq).toHomeo x = onRows Θ a b x := rfl

theorem rowHomeo_symm_apply (Θ : Bool × Z ≃ₜ Bool × Z) (hab : a ≠ b) (hq) (x : Space) :
    (rowHomeo Θ hab hq).toHomeo.symm x = onRows Θ.symm a b x := rfl

namespace PortHomeo

/-- The inverse port homeomorphism. -/
def symm (s : PortHomeo) : PortHomeo where
  toHomeo := s.toHomeo.symm
  map_neg := by rw [Homeomorph.symm_apply_eq, s.map_neg]
  map_topPt n := by rw [Homeomorph.symm_apply_eq, s.map_topPt]

/-- The action on ordinary points. -/
def ord (s : PortHomeo) (x : BiconnectedBridge.Ord) : BiconnectedBridge.Ord :=
  ⟨s.toHomeo x.val, fun h ↦ x.property.1 (s.toHomeo.injective (h.trans s.map_neg.symm)),
    fun n h ↦ x.property.2 n (s.toHomeo.injective (h.trans (s.map_topPt n).symm))⟩

theorem ord_symm_ord (s : PortHomeo) (x : BiconnectedBridge.Ord) : s.ord (s.symm.ord x) = x :=
  Subtype.ext (s.toHomeo.apply_symm_apply x.val)

end PortHomeo

/-! ### Relabelling the tree -/

open BiconnectedBridgeTree

variable {B : Type}

/-- The root vertex, at which the hotel acts. -/
abbrev root : BiconnectedBridgeTree B := .apex 0

open scoped Classical in
/-- Apply a port homeomorphism to the bridge attached at the root, carrying every subtree along
with its addresses. -/
def lift (s : PortHomeo) : BiconnectedBridgeTree B → BiconnectedBridgeTree B
  | .apex n => .apex n
  | .base b => .base b
  | .child w x => .child (lift s w) (if w = root then s.ord x else x)

theorem lift_eq_root_iff (s : PortHomeo) (w : BiconnectedBridgeTree B) :
    lift s w = root ↔ w = root := by
  cases w <;> simp [lift]

open scoped Classical in
theorem lift_copy (s : PortHomeo) (w : BiconnectedBridgeTree B) (x : Space) :
    lift s (copy w x) = copy (lift s w) (if w = root then s.toHomeo x else x) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · split_ifs <;> simp [s.map_neg]
  · split_ifs <;> simp [s.map_topPt, lift]
  · rw [copy_ord, lift]
    split_ifs with h
    · exact (copy_ord _ (s.ord p)).symm
    · exact (copy_ord _ p).symm

theorem lift_root_copy (s : PortHomeo) (x : Space) :
    lift s (copy (root : BiconnectedBridgeTree B) x) = copy root (s.toHomeo x) := by
  rw [lift_copy, ite_eq_left rfl]; rfl

theorem lift_symm_lift (s : PortHomeo) (v : BiconnectedBridgeTree B) :
    lift s (lift s.symm v) = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w x ih =>
    by_cases h : w = root
    · subst h
      simp [lift, PortHomeo.ord_symm_ord]
    · have h' : ¬ lift s.symm w = root := fun h' ↦ h ((lift_eq_root_iff _ _).1 h')
      simp only [lift, h, h', ite_false, ih]

variable [TopologicalSpace B]

/-- A map out of the tree is continuous when it is continuous on the seed and on every bridge. -/
theorem continuous_of_forall {Y : Type*} [TopologicalSpace Y] {f : BiconnectedBridgeTree B → Y}
    (hb : Continuous (f ∘ base)) (hc : ∀ w, Continuous (f ∘ copy w)) : Continuous f :=
  continuous_def.2 fun _ hU ↦ ⟨hU.preimage hb, fun w ↦ hU.preimage (hc w)⟩

theorem continuous_lift (s : PortHomeo) : Continuous (lift (B := B) s) := by
  classical
  refine continuous_of_forall (by simpa [Function.comp_def, lift] using continuous_base)
    fun w ↦ ?_
  have : lift s ∘ copy w = copy (lift s w) ∘ fun x ↦ if w = root then s.toHomeo x else x :=
    funext fun x ↦ lift_copy s w x
  rw [this]
  refine (continuous_copy _).comp ?_
  split_ifs
  · exact s.toHomeo.continuous
  · exact continuous_id

/-- The relabelling homeomorphism of the tree. -/
def liftHomeo (s : PortHomeo) : BiconnectedBridgeTree B ≃ₜ BiconnectedBridgeTree B where
  toFun := lift s
  invFun := lift s.symm
  left_inv v := by simpa [PortHomeo.symm] using lift_symm_lift s.symm v
  right_inv := lift_symm_lift s
  continuous_toFun := continuous_lift s
  continuous_invFun := continuous_lift s.symm

theorem liftHomeo_apply (s : PortHomeo) (v : BiconnectedBridgeTree B) :
    liftHomeo s v = lift s v := rfl

theorem liftHomeo_symm_apply (s : PortHomeo) (v : BiconnectedBridgeTree B) :
    (liftHomeo s).symm v = lift s.symm v := rfl

/-! ### Subtrees below the root bridge -/

/-- `v` lies in the subtree of a child of the root over a point of `V`. -/
def InSub (V : Set Space) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w x => (w = root ∧ x.val ∈ V) ∨ InSub V w

/-- `V` contains no port of the bridge. -/
def PortFree (V : Set Space) : Prop := neg ∉ V ∧ ∀ n, topPt n ∉ V

omit [TopologicalSpace B] in
theorem inSub_copy {V : Set Space} (hV : PortFree V) (w : BiconnectedBridgeTree B) (x : Space) :
    InSub V (copy w x) ↔ (x ∉ range topPt ∧ InSub V w) ∨ (w = root ∧ x ∈ V) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp only [copy_neg, hV.1, and_false, or_false]
    exact ⟨fun h ↦ ⟨fun ⟨n, hn⟩ ↦ BiconnectedBridge.topPt_ne_neg n hn, h⟩, fun h ↦ h.2⟩
  · simp only [copy_topPt, InSub, mem_range_self, not_true_eq_false, false_and, hV.2 n,
      and_false, or_false]
  · rw [copy_ord, InSub]
    have : p.val ∉ range topPt := fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
    simp only [this, not_false_eq_true, true_and]
    tauto

omit [TopologicalSpace B] in
theorem inSub_copy_root {V : Set Space} (hV : PortFree V) (x : Space) :
    InSub V (copy (root : BiconnectedBridgeTree B) x) ↔ x ∈ V := by
  rw [inSub_copy hV]
  simp [InSub]

theorem isOpen_inSub {V : Set Space} (hV : IsOpen V) (hPF : PortFree V) :
    IsOpen {v : BiconnectedBridgeTree B | InSub V v} := by
  classical
  refine isOpen_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {v : BiconnectedBridgeTree B | InSub V v} = ∅ := by
      ext; simp [InSub]
    rw [this]; exact isOpen_empty
  · have hT : IsOpen (range topPt)ᶜ := by
      rw [← image_univ]; exact (BiconnectedBridge.isClosed_topPts univ).isOpen_compl
    have : copy w ⁻¹' {v | InSub V v} =
        {x | x ∉ range topPt ∧ InSub V w} ∪ {x | w = root ∧ x ∈ V} := by
      ext x; exact inSub_copy hPF w x
    rw [this]
    refine IsOpen.union ?_ ?_
    · by_cases h : InSub V w
      · have : {x | x ∉ range topPt ∧ InSub V w} = (range topPt)ᶜ := by
          ext x; exact and_iff_left h
        rw [this]; exact hT
      · have : {x : Space | x ∉ range topPt ∧ InSub V w} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.2) id
        rw [this]; exact isOpen_empty
    · by_cases h : w = root
      · have : {x | w = root ∧ x ∈ V} = V := by ext x; exact and_iff_right h
        rw [this]; exact hV
      · have : {x : Space | w = root ∧ x ∈ V} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.1) id
        rw [this]; exact isOpen_empty

omit [TopologicalSpace B] in
theorem inSub_singleton_unique {x x' : Space} {w : BiconnectedBridgeTree B}
    (h : InSub {x} w) (h' : InSub {x'} w) : x = x' := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w y ih =>
    rcases h with ⟨hw, hx⟩ | h
    · rcases h' with ⟨-, hx'⟩ | h'
      · exact (mem_singleton_iff.1 hx).symm.trans (mem_singleton_iff.1 hx')
      · subst hw; exact h'.elim
    · rcases h' with ⟨hw, -⟩ | h'
      · subst hw; exact h.elim
      · exact ih h h'

omit [TopologicalSpace B] in
theorem exists_of_inSub {V : Set Space} {w : BiconnectedBridgeTree B} (h : InSub V w) :
    ∃ x ∈ V, InSub {x} w := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w y ih =>
    rcases h with ⟨hw, hy⟩ | h
    · exact ⟨y.val, hy, Or.inl ⟨hw, rfl⟩⟩
    · obtain ⟨x, hx, hxw⟩ := ih h
      exact ⟨x, hx, Or.inr hxw⟩

omit [TopologicalSpace B] in
theorem lift_of_not_inSub (s : PortHomeo) {v : BiconnectedBridgeTree B}
    (hv : ¬ InSub {x | s.toHomeo x ≠ x} v) : lift s v = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w y ih =>
    simp only [InSub, not_or, not_and] at hv
    rw [lift, ih hv.2]
    split_ifs with h
    · exact congrArg _ (Subtype.ext (not_not.1 (hv.1 h)))
    · rfl

/-- The children of the root over points of `S`. -/
def level (S : Set Space) : Set (BiconnectedBridgeTree B) :=
  {v | ∃ y : BiconnectedBridge.Ord, v = .child root y ∧ y.val ∈ S}

omit [TopologicalSpace B] in
theorem copy_mem_level {S : Set Space} (hS : PortFree S) (w : BiconnectedBridgeTree B)
    (x : Space) : copy w x ∈ level S ↔ (x = neg ∧ w ∈ level S) ∨ (w = root ∧ x ∈ S) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp [hS.1]
  · simp only [copy_topPt, hS.2 n, and_false, or_false]
    constructor
    · rintro ⟨y, hy, -⟩; cases hy
    · rintro ⟨h, -⟩; exact (BiconnectedBridge.topPt_ne_neg n h).elim
  · rw [copy_ord]
    constructor
    · rintro ⟨y, hy, hyS⟩
      simp only [BiconnectedBridgeTree.child.injEq] at hy
      obtain ⟨rfl, rfl⟩ := hy
      exact Or.inr ⟨rfl, hyS⟩
    · rintro (⟨h, -⟩ | ⟨rfl, h⟩)
      · exact (p.property.1 h).elim
      · exact ⟨p, rfl, h⟩

theorem isClosed_level {S : Set Space} (hS : IsClosed S) (hPF : PortFree S) :
    IsClosed (level (B := B) S) := by
  classical
  refine isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' level (B := B) S = ∅ := by
      ext b; simp only [mem_preimage, level, mem_empty_iff_false, iff_false]
      rintro ⟨y, hy, -⟩; cases hy
    rw [this]; exact isClosed_empty
  · have : copy w ⁻¹' level S = {x | x = neg ∧ w ∈ level S} ∪ {x | w = root ∧ x ∈ S} := by
      ext x; exact copy_mem_level hPF w x
    rw [this]
    refine IsClosed.union ?_ ?_
    · by_cases h : w ∈ level S
      · have : {x | x = neg ∧ w ∈ level S} = {neg} := by ext x; exact and_iff_left h
        rw [this]; exact isClosed_singleton
      · have : {x : Space | x = neg ∧ w ∈ level S} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.2) id
        rw [this]; exact isClosed_empty
    · by_cases h : w = root
      · have : {x | w = root ∧ x ∈ S} = S := by ext x; exact and_iff_right h
        rw [this]; exact hS
      · have : {x : Space | w = root ∧ x ∈ S} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.1) id
        rw [this]; exact isClosed_empty

/-! ### Compact sets of the tree -/

instance : Nonempty BiconnectedBridge.Ord :=
  ⟨⟨slice 0 BiconnectedBridge.p,
    fun h ↦ BiconnectedBridge.neg_notMem_row 0 (h ▸ slice_mem_row_iff.2 rfl),
    fun _ h ↦ BiconnectedBridge.p_ne_q (congrArg (fun x : Space ↦ x.val.1) h)⟩⟩

/-- A compact set whose every subset is closed is finite. -/
theorem finite_of_isCompact_of_forall_isClosed {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : IsCompact S) (hcl : ∀ T ⊆ S, IsClosed T) : S.Finite := by
  obtain ⟨t, ht⟩ := hS.elim_finite_subcover (fun s : S ↦ (S \ {s.val})ᶜ)
    (fun s ↦ (hcl _ sdiff_subset).isOpen_compl) fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩
  refine (t.finite_toSet.image Subtype.val).subset fun x hx ↦ ?_
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (ht hx)
  have : x = s.val := by
    by_contra hne
    exact hxs ⟨hx, hne⟩
  exact ⟨s, hs, this.symm⟩

/-- A compact set of the tree meets the ordinary points of only finitely many bridges. -/
theorem finite_bodies {K : Set (BiconnectedBridgeTree B)} (hK : IsCompact K) :
    {w | ∃ y : BiconnectedBridge.Ord, BiconnectedBridgeTree.child w y ∈ K}.Finite := by
  classical
  set D := {w | ∃ y : BiconnectedBridge.Ord, BiconnectedBridgeTree.child w y ∈ K}
  choose! y hy using fun w (hw : w ∈ D) ↦ hw
  set S := (fun w ↦ BiconnectedBridgeTree.child w (y w)) '' D
  have hcl : ∀ T ⊆ S, IsClosed T := by
    intro T hT
    refine isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' T = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨w, -, hw⟩ := hT hb
        cases hw
      rw [this]; exact isClosed_empty
    · refine (((finite_singleton neg).insert (y w).val).subset ?_).isClosed
      intro x hx
      rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
      · exact Or.inr rfl
      · obtain ⟨w', -, hw'⟩ := hT hx
        simp at hw'
      · obtain ⟨w', -, hw'⟩ := hT hx
        rw [copy_ord] at hw'
        simp only [BiconnectedBridgeTree.child.injEq] at hw'
        obtain ⟨rfl, rfl⟩ := hw'
        exact Or.inl rfl
  have hSK : S ⊆ K := by
    rintro _ ⟨w, hw, rfl⟩
    exact hy w hw
  have hS := finite_of_isCompact_of_forall_isClosed (hK.of_isClosed_subset (hcl S le_rfl) hSK) hcl
  refine hS.of_finite_image fun w _ w' _ h ↦ ?_
  simp only [BiconnectedBridgeTree.child.injEq] at h
  exact h.1

/-! ### Failure of continuous inversion -/

/-- If, for every finite family of compact-open conditions satisfied by the identity, some
homeomorphism satisfying them has an inverse failing a fixed compact-open condition satisfied by
the identity, then `Homeo(X)` is not a topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_inversion {X : Type*} [TopologicalSpace X] {K₀ W₀ : Set X}
    (hK₀ : IsCompact K₀) (hW₀ : IsOpen W₀) (hKW : K₀ ⊆ W₀)
    (H : ∀ P : Set (Set X × Set X), P.Finite → (∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) →
      ∃ h : X ≃ₜ X, (∀ p ∈ P, MapsTo h p.1 p.2) ∧ ¬ MapsTo h.symm K₀ W₀) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun f : X ≃ₜ X ↦ f.symm) := h.continuous_symm
  let Bs : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | MapsTo φ K₀ W₀}
  have hB : IsOpen Bs :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hW₀).preimage continuous_induced_dom
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hB.preimage hc)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ (fun f : X ≃ₜ X ↦ f.symm) ⁻¹' Bs := fun x hx ↦ hKW hx
    rw [← hOA] at this
    exact this
  rw [ContinuousMap.compactOpen_eq] at hO
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSO⟩ := hbasis.isOpen_iff.1 hO _ hrefl
  have hch : ∀ t ∈ S, ∃ p : Set X × Set X,
      IsCompact p.1 ∧ IsOpen p.2 ∧ t = {f : C(X, X) | MapsTo f p.1 p.2} := by
    intro t ht
    obtain ⟨K, hK, U, hU, rfl⟩ := hSsub ht
    exact ⟨(K, U), hK, hU, rfl⟩
  choose! φ hφ using hch
  have hP : ∀ p ∈ φ '' S, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨(hφ t ht).1, (hφ t ht).2.1, fun y hy ↦ ?_⟩
    have hid := hreflS t ht
    rw [(hφ t ht).2.2] at hid
    exact hid hy
  obtain ⟨g, hg, hgx⟩ := H _ (hSfin.image φ) hP
  have hmem : g ∈ (fun f : X ≃ₜ X ↦ f.symm) ⁻¹' Bs := by
    rw [← hOA]
    apply hSO
    intro t ht
    rw [(hφ t ht).2.2]
    exact hg _ ⟨t, ht, rfl⟩
  exact hgx hmem

/-! ### Hotels at the legs over `3⁻ᵏ / 4` -/

theorem isCantorSim_pow (k : ℕ) : IsCantorSim ((1 / 3) ^ k) 0 := by
  induction k with
  | zero => exact ⟨by norm_num, le_rfl, by norm_num, fun t _ ↦ by simp⟩
  | succ k ih =>
    have := ih.comp isCantorSim_third
    rwa [mul_zero, add_zero, ← pow_succ] at this

theorem isCantorSim_ninth : IsCantorSim (1 / 9) (2 / 9) := by
  obtain ⟨α, β, h, hfix, hα, -⟩ := exists_isCantorSim 0
  norm_num at hα
  subst hα
  obtain rfl : β = 2 / 9 := by linarith
  exact h

theorem cyl (k : ℕ) : Cyl ((1 / 3) ^ k * (1 / 9)) ((1 / 3) ^ k * (2 / 9)) := by
  refine ⟨?_, fun s hs ↦ ?_⟩
  · have := (isCantorSim_pow k).comp isCantorSim_ninth
    rwa [add_zero] at this
  · have g := (isCantorSim_pow k).gap (a := 1 / 9) (b := 2 / 9) (by norm_num) (by norm_num)
      (fun s hs ↦ not_mem_cantorSet_of_mem_Ioo' hs)
    exact g s ⟨by linarith [hs.1], by linarith [hs.2]⟩

theorem pow_mem_cantorSet (k : ℕ) : (1 / 3 : ℝ) ^ k ∈ cantorSet := by
  have := ((isCantorSim_pow k).2.2.2 1 ⟨zero_le_one, le_rfl⟩).2 one_mem_cantorSet
  rwa [mul_one, add_zero] at this

/-- The point `0` of the Cantor set is not an endpoint of a deleted interval. -/
theorem zero_not_mem_endpoints : (0 : ℝ) ∉ endpoints := by
  rintro ⟨-, ⟨d, hd, -, hgap⟩ | ⟨d, hd0, hd, -⟩⟩
  · obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hd (by norm_num : (1 / 3 : ℝ) < 1)
    exact disjoint_left.1 hgap ⟨by positivity, hk⟩ (pow_mem_cantorSet k)
  · linarith

theorem someEndpoint_pos : 0 < someEndpoint := by
  have h0 : someEndpoint ≠ 0 := fun h ↦ zero_not_mem_endpoints (h ▸ someEndpoint_mem)
  exact lt_of_le_of_ne (cantorSet_subset_unitInterval someEndpoint_mem.1).1 (Ne.symm h0)

theorem mem_params_leg (k : ℕ) {y : ℝ} (hy : y ∈ Ico (0 : ℝ) (1 / 2)) (hirr : Irrational y) :
    ((1 / 3 : ℝ) ^ k * (1 / 4), y) ∈ params := by
  have hI : (1 / 4 : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have hc := ((isCantorSim_pow k).2.2.2 (1 / 4) (Ioo_subset_Icc_self hI)).2 quarter_mem_cantorSet
  have he := (isCantorSim_pow k).mem_endpoints_iff hI
  rw [add_zero] at hc he
  exact ⟨hc, hy, iff_of_false (fun h ↦ quarter_not_mem_endpoints (he.1 h)) hirr⟩

theorem mem_params_zero {y : ℝ} (hy : y ∈ Ico (0 : ℝ) (1 / 2)) (hirr : Irrational y) :
    ((0 : ℝ), y) ∈ params :=
  ⟨zero_mem_cantorSet, hy, iff_of_false zero_not_mem_endpoints hirr⟩

/-! ### A row of the root bridge -/

/-- The leg of a point of the bridge. -/
def legX (x : Space) : ℝ := x.val.1.val.1

theorem continuous_legX : Continuous legX :=
  continuous_fst.comp (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))

theorem legX_neg : legX neg = someEndpoint := rfl

theorem legX_topPt (n : ℕ) : legX (topPt n) = someEndpoint := rfl

theorem legX_slice (n : ℕ) (z : Z) : legX (slice n z) = z.val.1 := rfl

theorem portFree_of_legX_lt {S : Set Space} (h : ∀ x ∈ S, legX x < someEndpoint) :
    PortFree S :=
  ⟨fun hn ↦ (h _ hn).ne (legX_neg), fun n hn ↦ (h _ hn).ne (legX_topPt n)⟩

theorem portFree_row (a : ℕ) : PortFree (row a \ {topPt a}) := by
  refine ⟨fun h ↦ BiconnectedBridge.neg_notMem_row a h.1, fun n h ↦ h.2 ?_⟩
  rw [(BiconnectedBridge.topPt_mem_row n a).1 h.1]
  rfl

theorem isOpen_row_diff (a : ℕ) : IsOpen (row a \ {topPt a}) :=
  (BiconnectedBridge.isClopen_row a).isOpen.sdiff isClosed_singleton

theorem slice_ne_topPt {n : ℕ} {z : Z} (hz : z.val.1 < someEndpoint) : slice n z ≠ topPt n :=
  fun h ↦ hz.ne (congrArg legX h)

/-- On the legs at most `ρ < e`, a row of the root bridge embeds into the tree. -/
theorem isInducing_rowMap (a : ℕ) {ρ : ℝ} (hρ : ρ < someEndpoint) :
    IsInducing fun z : {z : Z // z.val.1 ≤ ρ} ↦
      (copy root (slice a z.val) : BiconnectedBridgeTree B) := by
  have hc : Continuous fun z : {z : Z // z.val.1 ≤ ρ} ↦
      (copy root (slice a z.val) : BiconnectedBridgeTree B) :=
    (continuous_copy _).comp ((BiconnectedBridge.continuous_slice a).comp continuous_subtypeVal)
  refine ⟨le_antisymm hc.le_induced (TopologicalSpace.le_def.2 fun s hs ↦ ?_)⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hs
  have hO : IsOpen (slice a '' V \ {topPt a}) :=
    ((BiconnectedBridge.isOpenEmbedding_slice a).isOpenMap V hV).sdiff isClosed_singleton
  have hPF : PortFree (slice a '' V \ {topPt a}) := by
    refine ⟨fun ⟨⟨z, _, hz⟩, _⟩ ↦ BiconnectedBridge.neg_notMem_row a
      (hz ▸ slice_mem_row_iff.2 rfl), fun n ⟨⟨z, _, hz⟩, hn⟩ ↦ hn ?_⟩
    have : n = a := ((BiconnectedBridge.topPt_mem_row n a).1 (hz ▸ slice_mem_row_iff.2 rfl))
    rw [this]; rfl
  refine isOpen_induced_iff.2 ⟨_, isOpen_inSub (B := B) hO hPF, ?_⟩
  ext z
  change InSub _ _ ↔ _
  rw [inSub_copy_root hPF]
  constructor
  · rintro ⟨⟨w, hw, hwz⟩, -⟩
    change z.val ∈ V
    rw [← (BiconnectedBridge.isOpenEmbedding_slice a).injective hwz]
    exact hw
  · intro hz
    exact ⟨⟨_, hz, rfl⟩, slice_ne_topPt (z.property.trans_lt hρ)⟩

/-! ### The main theorem -/

/-- **The homeomorphism group of an ultrafilter bridge tree is not a topological group in the
compact-open topology:** inversion is discontinuous. -/
theorem not_compactOpenHomeoGroup (B : Type) [TopologicalSpace B] :
    ¬ CompactOpenHomeoGroup (BiconnectedBridgeTree B) := by
  classical
  obtain ⟨y0, hy0irr, hy0, hy0'⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 / 2 by norm_num)
  have hy0I : y0 ∈ Ico (0 : ℝ) (1 / 2) := ⟨hy0.le, hy0'⟩
  set e := someEndpoint with he_def
  have he : 0 < e := someEndpoint_pos
  let c : ℕ → Z := fun k ↦ ⟨_, mem_params_leg k hy0I hy0irr⟩
  let c₀ : Z := ⟨_, mem_params_zero hy0I hy0irr⟩
  have hpow : Tendsto (fun k : ℕ ↦ (1 / 3 : ℝ) ^ k) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hlim : Tendsto c atTop (𝓝 c₀) := by
    refine tendsto_subtype_rng.2 (Tendsto.prodMk_nhds ?_ tendsto_const_nhds)
    simpa using hpow.mul_const (1 / 4 : ℝ)
  let f0 : Z → BiconnectedBridgeTree B := fun z ↦ copy root (slice 0 z)
  have hf0 : Continuous f0 :=
    (continuous_copy _).comp (BiconnectedBridge.continuous_slice 0)
  have hK₀ : IsCompact (f0 '' insert c₀ (range c)) := hlim.isCompact_insert_range.image hf0
  have hW₀ := isOpen_inSub (B := B) (isOpen_row_diff 0) (portFree_row 0)
  have hirr_ne : ∀ z : Z, z.val.2 = y0 → slice 0 z ∈ row 0 \ {topPt 0} := by
    intro z hz
    refine ⟨slice_mem_row_iff.2 rfl, fun h ↦ hy0irr ⟨1 / 4, ?_⟩⟩
    have h' := congrArg (fun x : Space ↦ x.val.1.val.2) (mem_singleton_iff.1 h)
    rw [← hz]
    refine Eq.trans ?_ h'.symm
    norm_num [topPt, slice, BiconnectedBridge.q]
  refine not_compactOpenHomeoGroup_of_inversion hK₀ hW₀ ?_ ?_
  · rintro _ ⟨z, hz, rfl⟩
    refine (inSub_copy_root (portFree_row 0) _).2 (hirr_ne _ ?_)
    rcases hz with rfl | ⟨k, rfl⟩ <;> rfl
  intro P hPfin hP
  set ρ := e / 2 with hρ_def
  have hρ0 : 0 < ρ := half_pos he
  have hρe : ρ < e := half_lt_self he
  let Sρ : Set Space := {x | legX x ≤ ρ}
  have hSρ : IsClosed Sρ := isClosed_le continuous_legX continuous_const
  have hSρPF : PortFree Sρ := portFree_of_legX_lt fun x hx ↦ lt_of_le_of_lt hx hρe
  have hL : IsClosed (level (B := B) Sρ) := isClosed_level hSρ hSρPF
  have hSa : IsClosed (Sρ ∩ row 0) := hSρ.inter (BiconnectedBridge.isClopen_row 0).isClosed
  have hSaPF : PortFree (Sρ ∩ row 0) :=
    portFree_of_legX_lt fun x hx ↦ lt_of_le_of_lt hx.1 hρe
  have hLa : IsClosed (level (B := B) (Sρ ∩ row 0)) := isClosed_level hSa hSaPF
  have hind := isInducing_rowMap (B := B) 0 hρe
  -- The data attached to each compact-open condition.
  have hdata : ∀ pr ∈ P, ∃ t : Finset ℕ, ∃ Lg : Set ℝ, ∃ δ : ℝ, Lg.Finite ∧ 0 < δ ∧
      (pr.1 ∩ level Sρ ⊆ ⋃ n ∈ t, {v | InSub (row n \ {topPt n}) v}) ∧
      (∀ w y x, BiconnectedBridgeTree.child w y ∈ pr.1 → InSub {x} w → legX x ∈ Lg) ∧
      (∀ z : Z, z.val.1 ≤ ρ → f0 z ∈ pr.1 → ∀ z' : Z, dist z' z < δ → f0 z' ∈ pr.2) := by
    intro pr hpr
    obtain ⟨hK, hU, hKU⟩ := hP pr hpr
    have hcov : pr.1 ∩ level Sρ ⊆
        ⋃ n, {v : BiconnectedBridgeTree B | InSub (row n \ {topPt n}) v} := by
      rintro _ ⟨-, y, rfl, -⟩
      rcases BiconnectedBridge.eq_neg_or_slice y.val with h | ⟨n, z, h⟩
      · exact (y.property.1 h).elim
      · refine mem_iUnion.2 ⟨n, Or.inl ⟨rfl, ?_, fun h' ↦ y.property.2 n (mem_singleton_iff.1 h')⟩⟩
        rw [h]
        exact slice_mem_row_iff.2 rfl
    obtain ⟨t, ht⟩ := (hK.inter_right hL).elim_finite_subcover _
      (fun n ↦ isOpen_inSub (isOpen_row_diff n) (portFree_row n)) hcov
    set D := {w | ∃ y : BiconnectedBridge.Ord, BiconnectedBridgeTree.child w y ∈ pr.1}
    have hD : D.Finite := finite_bodies hK
    have hKa : IsCompact (Subtype.val '' ((fun z : {z : Z // z.val.1 ≤ ρ} ↦
        (copy root (slice 0 z.val) : BiconnectedBridgeTree B)) ⁻¹'
          (pr.1 ∩ level (Sρ ∩ row 0)))) := by
      refine (hind.isCompact_preimage' (hK.inter_right hLa) ?_).image continuous_subtypeVal
      rintro _ ⟨-, y, rfl, hyS, hyrow⟩
      refine ⟨⟨y.val.val.1, hyS⟩, ?_⟩
      change copy root (slice 0 y.val.val.1) = _
      rw [← eq_slice_of_mem_row hyrow, copy_ord]
    obtain ⟨δ, hδ, hsub⟩ := hKa.exists_thickening_subset_open (hU.preimage hf0) (by
      rintro _ ⟨z, hz, rfl⟩
      exact hKU hz.1)
    refine ⟨t, ⋃ w ∈ D, legX '' {x | InSub {x} w}, δ,
      hD.biUnion fun w _ ↦ (Set.Subsingleton.finite fun x hx x' hx' ↦
        inSub_singleton_unique hx hx').image _, hδ, ht, ?_, ?_⟩
    · intro w y x hwy hx
      exact mem_iUnion₂.2 ⟨w, ⟨y, hwy⟩, x, hx, rfl⟩
    · intro z hzρ hz z' hz'
      refine hsub (Metric.mem_thickening_iff.2 ⟨z, ⟨⟨z, hzρ⟩, ⟨hz, ?_⟩, rfl⟩, hz'⟩)
      exact (copy_mem_level hSaPF root _).2 (Or.inr ⟨rfl, hzρ, slice_mem_row_iff.2 rfl⟩)
  choose! t Lg δ hLg hδ hT hE hM using hdata
  -- The second row, and the cylinder.
  have hF : (⋃ pr ∈ P, (t pr : Set ℕ)).Finite := hPfin.biUnion fun pr _ ↦ (t pr).finite_toSet
  obtain ⟨b, hb⟩ := (hF.insert 0).exists_notMem
  have hab : (0 : ℕ) ≠ b := fun h ↦ hb (Or.inl h.symm)
  have hbT : ∀ pr ∈ P, b ∉ t pr := fun pr hpr h ↦ hb (Or.inr (mem_biUnion hpr h))
  have hLfin : (⋃ pr ∈ P, Lg pr).Finite := hPfin.biUnion hLg
  have hk_ev : ∀ᶠ k in atTop, (1 / 3 : ℝ) ^ k < ρ ∧ (∀ pr ∈ P, (1 / 3 : ℝ) ^ k < δ pr) ∧
      ∀ x ∈ ⋃ pr ∈ P, Lg pr, 0 < x → (1 / 3 : ℝ) ^ k < x := by
    refine (hpow.eventually (gt_mem_nhds hρ0)).and
      (((eventually_all_finite hPfin).2 fun pr hpr ↦ hpow.eventually (gt_mem_nhds (hδ pr hpr))).and
        ((eventually_all_finite hLfin).2 fun x _ ↦ ?_))
    by_cases hx : 0 < x
    · exact (hpow.eventually (gt_mem_nhds hx)).mono fun _ h _ ↦ h
    · exact Eventually.of_forall fun _ h ↦ absurd h hx
  obtain ⟨k, hkρ, hkδ, hkL⟩ := hk_ev.exists
  set tk := (1 / 3 : ℝ) ^ k with htk_def
  have htk : 0 < tk := by positivity
  have H : Cyl (tk * (1 / 9)) (tk * (2 / 9)) := cyl k
  have hbig : ∀ z ∈ Cyl.big (tk * (1 / 9)) (tk * (2 / 9)), 0 < z.val.1 ∧ z.val.1 < tk := by
    intro z hz
    have h1 : tk * (2 / 9) ≤ z.val.1 := hz.1
    have h2 : z.val.1 ≤ tk * (2 / 9) + tk * (1 / 9) / 3 := hz.2
    constructor <;> linarith
  have hq : ∀ c, H.homeo (c, BiconnectedBridge.q) = (c, BiconnectedBridge.q) := fun c ↦
    H.homeo_of_not_mem fun h ↦ by
      have h1 := (hbig _ h).2
      have h2 : (BiconnectedBridge.q).val.1 = e := rfl
      linarith
  let σ := rowHomeo H.homeo hab hq
  have hmoved : ∀ x, σ.toHomeo x ≠ x →
      ∃ c z, x = emb 0 b (c, z) ∧ z ∈ Cyl.big (tk * (1 / 9)) (tk * (2 / 9)) := by
    intro x hx
    rcases onRows_cases (Θ := H.homeo) hab x with ⟨⟨c, z⟩, rfl, h⟩ | ⟨-, -, h⟩
    · refine ⟨c, z, rfl, by_contra fun hz ↦ hx ?_⟩
      rw [rowHomeo_apply, h, H.homeo_of_not_mem hz]
    · exact (hx h).elim
  refine ⟨liftHomeo σ, fun pr hpr ↦ ?_, ?_⟩
  · intro v hv
    rw [liftHomeo_apply]
    by_cases hm : InSub {x | σ.toHomeo x ≠ x} v
    swap
    · rw [lift_of_not_inSub σ hm]
      exact (hP pr hpr).2.2 hv
    cases v with
    | apex n => exact hm.elim
    | base _ => exact hm.elim
    | child w y =>
      rcases hm with ⟨rfl, hy⟩ | hw
      · obtain ⟨c, z, hyz, hz⟩ := hmoved _ hy
        have hz' := hbig z hz
        have hzρ : z.val.1 ≤ ρ := by linarith [hz'.2]
        cases c with
        | false =>
          exfalso
          have hmem : BiconnectedBridgeTree.child root y ∈ pr.1 ∩ level Sρ :=
            ⟨hv, y, rfl, show legX y.val ≤ ρ by rw [hyz]; exact hzρ⟩
          obtain ⟨n, hn, hin⟩ := mem_iUnion₂.1 (hT pr hpr hmem)
          rcases hin with ⟨-, hyrow, -⟩ | hin
          · rw [hyz] at hyrow
            have : b = n := slice_mem_row_iff.1 hyrow
            exact hbT pr hpr (this ▸ hn)
          · exact hin.elim
        | true =>
          have hyc : BiconnectedBridgeTree.child root y = f0 z := by
            rw [← copy_ord, hyz]; rfl
          rw [hyc]
          change lift σ (copy root (emb 0 b (true, z))) ∈ pr.2
          rw [lift_root_copy, rowHomeo_apply, onRows_emb hab, H.homeo_true]
          exact hM pr hpr z hzρ (hyc ▸ hv) _
            ((H.dist_lam_le z).trans_lt (by linarith [hkδ pr hpr]))
      · exfalso
        obtain ⟨x, hx, hxw⟩ := exists_of_inSub hw
        have hLx := hE pr hpr w y x hv hxw
        obtain ⟨c, z, rfl, hz⟩ := hmoved x hx
        have hz' := hbig z hz
        have := hkL _ (mem_iUnion₂.2 ⟨pr, hpr, hLx⟩) hz'.1
        have h3 : legX (emb 0 b (c, z)) = z.val.1 := rfl
        linarith [hz'.2]
  · intro hmaps
    have hck : c k ∈ Cyl.vac (tk * (1 / 9)) (tk * (2 / 9)) := by
      change tk * (1 / 4) ∈ Icc _ _
      constructor <;> linarith
    have := hmaps (mem_image_of_mem f0 (mem_insert_of_mem _ ⟨k, rfl⟩))
    rw [liftHomeo_symm_apply] at this
    change InSub _ (lift σ.symm (copy root (slice 0 (c k)))) at this
    rw [lift_root_copy, inSub_copy_root (portFree_row 0)] at this
    have h2 : σ.symm.toHomeo (slice 0 (c k)) = slice b (c k) := by
      change onRows H.homeo.symm 0 b (emb 0 b (true, c k)) = emb 0 b (false, c k)
      rw [onRows_emb hab, H.homeo_symm_true hck]
    rw [h2] at this
    exact hab (slice_mem_row_iff.1 this.1).symm

/-! ### The fourteen catalogue questions -/

open CompactOpenQuestions

/-- **TBE-OP-5945.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5945 : ¬ CompactOpenGroupBridgeTreeBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5946.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5946 : ¬ CompactOpenGroupBridgeTreeBingH :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5947.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5947 : ¬ CompactOpenGroupBridgeTreeCorkscrew :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5948.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5948 : ¬ CompactOpenGroupBridgeTreeCorkscrewBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5949.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5949 : ¬ CompactOpenGroupBridgeTreeDeletedCorkscrew :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5950.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5950 : ¬ CompactOpenGroupBridgeTreeDeletedCorkscrewBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5951.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5951 : ¬ CompactOpenGroupBridgeTreeDeletedPlank :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5952.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5952 : ¬ CompactOpenGroupBridgeTreeDeletedPlankBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5953.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5953 : ¬ CompactOpenGroupBridgeTreeOmegaOnePlusOne :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5954.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5954 : ¬ CompactOpenGroupBridgeTreeOrdinal :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5955.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5955 : ¬ CompactOpenGroupBridgeTreePlank :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5956.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5956 : ¬ CompactOpenGroupBridgeTreePlankBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5957.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5957 : ¬ CompactOpenGroupBridgeTreePlankOrdinal :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5958.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5958 : ¬ CompactOpenGroupBridgeTreePoint :=
  not_compactOpenHomeoGroup _

end TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion
