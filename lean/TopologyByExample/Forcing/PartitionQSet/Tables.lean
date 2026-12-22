/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Extend
public import TopologyByExample.Forcing.PartitionTight.Join
import TopologyByExample.Forcing.PartitionTight.Uniform

/-!
# Tables for the coding forcing

We consider tables which pair coding conditions with nodes, and which are closed under replacing
labels by larger ones. A condition which is undefined on a finite set `F` can be extended, without
values on `F`, such that all its extensions defined on `F` are paired with one node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y C Ω P le T T' p r s b : ZFSet.{u}}
  {n n' c m : ℕ} {u v w w₀ : Node} {F F' : List ℕ}

/-- A positive table below `p` which is closed under replacing the labels from level `n` on by
larger ones. -/
structure Tab (C Ω P T : ZFSet.{u}) (n : ℕ) (p : ZFSet.{u}) : Prop where
  /-- The table is closed under extensions of conditions. -/
  down : ∀ s ∈ P, s ⊆ p → ∀ s' ∈ P, s' ⊆ s → ∀ u,
    ZFSet.pair s (nd u) ∈ T → ZFSet.pair s' (nd u) ∈ T
  /-- Labels from level `n` on can be replaced by larger ones. -/
  mono : ∀ s ∈ P, ∀ u v, Under n u v → u.take n = v.take n → ZFSet.pair s (nd u) ∈ T →
    ZFSet.pair s (nd v) ∈ T
  /-- Each requirement can be treated below each condition by a further label. -/
  ext : ∀ s ∈ P, s ⊆ p → ∀ u, n ≤ u.length → ZFSet.pair s (nd u) ∈ T → ∀ b ∈ Ω, ∀ m,
    ∃ s' ∈ P, s' ⊆ s ∧ ∃ x, Good C b m x ∧ ZFSet.pair s' (nd (u ++ [x])) ∈ T

/-- The nodes of a table above `w₀`, with labels from level `n` on replaced by larger ones. The code
of the initial segment of length `n` is at most `c`. -/
def shade (P T : ZFSet.{u}) (w₀ : Node) (n c : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ s u, z = ZFSet.pair s (nd u) ∧ ∃ v, w₀ <+: v ∧ Under n v u ∧
    encode (v.take n) ≤ c ∧ ZFSet.pair s (nd v) ∈ T) (ZFSet.prod P ZFSet.omega)

/-- The pairs in the table. -/
theorem mem_shade : ZFSet.pair s (nd u) ∈ shade P T w₀ n c ↔ s ∈ P ∧ ∃ v, w₀ <+: v ∧
    Under n v u ∧ encode (v.take n) ≤ c ∧ ZFSet.pair s (nd v) ∈ T := by
  rw [shade, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_left (nd_mem_omega u)]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨s, u, rfl, h⟩⟩
  rintro ⟨s', u', he, h⟩
  obtain ⟨rfl, h1⟩ := ZFSet.pair_inj.mp he
  obtain rfl := nd_injective h1
  exact h

/-- Positive tables give tables which are closed under larger labels. -/
theorem tab_shade (hle : ∀ a ∈ P, ∀ b ∈ P, ZFSet.pair a b ∈ le ↔ a ⊆ b) (hp : p ∈ P)
    (hT : PosTable C Ω P le T p w₀) : Tab C Ω P (shade P T w₀ n c) n p := by
  refine ⟨fun s hs hsp s' hs' hss u h ↦ ?_, fun s hs u v huv _ h ↦ ?_,
    fun s hs hsp u hu h b hb m ↦ ?_⟩
  · obtain ⟨-, v, h1, h2, h3, h4⟩ := mem_shade.mp h
    exact mem_shade.mpr ⟨hs', v, h1, h2, h3, hT.down s hs s' hs' v ((hle s hs p hp).mpr hsp)
      ((hle s' hs' s hs).mpr hss) h4⟩
  · obtain ⟨-, w, h1, h2, h3, h4⟩ := mem_shade.mp h
    exact mem_shade.mpr ⟨hs, w, h1, h2.trans huv le_rfl, h3, h4⟩
  · obtain ⟨-, v, h1, h2, h3, h4⟩ := mem_shade.mp h
    obtain ⟨s', hs', h5, x, hx, h6⟩ := hT.ext s hs v ((hle s hs p hp).mpr hsp) h1 h4 b hb m
    refine ⟨s', hs', (hle s' hs' s hs).mp h5, x, hx, mem_shade.mpr ⟨hs', v ++ [x],
      h1.trans (List.prefix_append _ _), h2.append (.refl x), ?_, h6⟩⟩
    rwa [List.take_append_of_le_length (h2.1 ▸ hu)]

/-- Tables remain positive below smaller conditions. -/
theorem Tab.below (h : Tab C Ω P T n p) (hr : r ⊆ p) : Tab C Ω P T n r :=
  ⟨fun s hs hsr ↦ h.down s hs fun _ hx ↦ hr (hsr hx), h.mono,
    fun s hs hsr ↦ h.ext s hs fun _ hx ↦ hr (hsr hx)⟩

/-- For every requirement there is a good label. -/
theorem exists_good_label (C b : ZFSet.{u}) (m : ℕ) : ∃ x, Good C b m x :=
  ⟨label m [] 0, by simp, by simp⟩

/-- Two good labels are parts of one good label. -/
theorem exists_join {x y : ℕ} (hx : Good C b m x) (hy : Good C b m y) :
    ∃ z, Good C b m z ∧ Part x z ∧ Part y z := by
  obtain ⟨z, h1, -, h2, h3⟩ := exists_label m 0 [x, y] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl)
    exacts [hx.1, hy.1])
  refine ⟨z, ⟨h1, fun t ht ↦ ?_⟩, h3 x (by simp), h3 y (by simp)⟩
  obtain ⟨w, hw, h⟩ := h2 t ht
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl
  exacts [hx.2 t h, hy.2 t h]

/-- The last label of a node in a table can be replaced by a larger one. -/
theorem Tab.last (h : Tab C Ω P T n p) (hs : s ∈ P) (hn : n ≤ u.length) {x y : ℕ}
    (hx : Part x y) (hT : ZFSet.pair s (nd (u ++ [x])) ∈ T) : ZFSet.pair s (nd (u ++ [y])) ∈ T :=
  h.mono s hs _ _ ((Under.refl n u).append hx) (by
    rw [List.take_append_of_le_length hn, List.take_append_of_le_length hn]) hT

/-- Intersections of tables are positive. -/
theorem Tab.inter (h : Tab C Ω P T n p) (h' : Tab C Ω P T' n' p) (hn : n ≤ n') :
    Tab C Ω P (T ∩ T') n' p := by
  refine ⟨fun s hs hsp s' hs' hss u hm ↦ ?_, fun s hs u v huv he hm ↦ ?_,
    fun s hs hsp u hl hm b hb m ↦ ?_⟩ <;> obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hm
  · exact ZFSet.mem_inter.mpr ⟨h.down s hs hsp s' hs' hss u h1, h'.down s hs hsp s' hs' hss u h2⟩
  · refine ZFSet.mem_inter.mpr ⟨h.mono s hs u v ⟨huv.1, fun j x y hj hx hy ↦ ?_⟩ ?_ h1,
      h'.mono s hs u v huv he h2⟩
    · rcases Nat.lt_or_ge j n' with hj' | hj'
      · have h3 : (u.take n')[j]? = some x := by rw [List.getElem?_take_of_lt hj', hx]
        rw [he, List.getElem?_take_of_lt hj', hy] at h3
        exact Option.some.inj h3 ▸ .refl y
      · exact huv.2 j x y hj' hx hy
    · have := congrArg (List.take n) he
      rwa [List.take_take, List.take_take, min_eq_left hn] at this
  · obtain ⟨s₁, hs₁, h3, x₁, hx₁, h4⟩ := h.ext s hs hsp u (hn.trans hl) h1 b hb m
    have h5 : s₁ ⊆ p := fun _ hx ↦ hsp (h3 hx)
    obtain ⟨s₂, hs₂, h6, x₂, hx₂, h7⟩ := h'.ext s₁ hs₁ h5 u hl (h'.down s hs hsp s₁ hs₁ h3 u h2)
      b hb m
    obtain ⟨z, hz, hz₁, hz₂⟩ := exists_join hx₁ hx₂
    exact ⟨s₂, hs₂, fun _ hx ↦ h3 (h6 hx), z, hz, ZFSet.mem_inter.mpr
      ⟨h.last hs₂ (hn.trans hl) hz₁ (h.down s₁ hs₁ h5 s₂ hs₂ h6 _ h4), h'.last hs₂ hl hz₂ h7⟩⟩

/-! ### Conditions which are defined on a finite set -/

/-- The condition is not defined at any member of `F`. -/
def Off (e r : ZFSet.{u}) (F : List ℕ) : Prop := ∀ k ∈ F, Free e r (zfNat k)

/-- The condition is defined at all members of `F`. -/
def Full (e r : ZFSet.{u}) (F : List ℕ) : Prop := ∀ k ∈ F, ¬ Free e r (zfNat k)

/-- All extensions of `r` in `P` which are defined on `F` are paired with `u` in the table. -/
def Dcd (e P T r : ZFSet.{u}) (F : List ℕ) (u : Node) : Prop :=
  ∀ s ∈ P, s ⊆ r → Full e s F → ZFSet.pair s (nd u) ∈ T

/-- Extensions are defined on larger sets. -/
theorem Full.mono (h : Full e r F) (hs : s ⊆ r) : Full e s F :=
  fun k hk hf ↦ h k hk (hf.mono hs)

/-- Decisions remain valid for smaller conditions and larger finite sets. -/
theorem Dcd.mono (h : Dcd e P T r F u) (hs : s ⊆ r) (hF : F ⊆ F') : Dcd e P T s F' u :=
  fun t ht hts hf ↦ h t ht (fun _ hx ↦ hs (hts hx)) fun k hk ↦ hf k (hF hk)

/-- The set of the members of a list. -/
def setOf (F : List ℕ) : ZFSet.{u} := natSet {k | k ∈ F}

/-- Quantifying over the members of a list. -/
theorem forall_setOf {R : ZFSet.{u} → Prop} :
    (∀ k ∈ setOf F, R k) ↔ ∀ k ∈ F, R (zfNat k) := by
  refine ⟨fun h k hk ↦ h _ (zfNat_mem_natSet.mpr hk), fun h k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
  exact h k (zfNat_mem_natSet.mp hk)

/-- Finite sets of numbers belong to the model. -/
theorem setOf_mem (F : List ℕ) : setOf F ∈ V := by
  have h := Ar.listMem (α := ℕ) (arithClosed_reals (V := V)) (f := fun k ↦ k) (l := fun _ ↦ F)
    Primrec.id (.const F)
  have h1 : natSet _ ∈ V := h
  simpa [setOf] using h1

/-- Finite sets of numbers are bounded. -/
theorem setOf_subset (F : List ℕ) : ∃ m : ℕ, setOf.{u} F ⊆ zfNat m := by
  refine ⟨F.sum + 1, fun k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (List.le_sum_of_mem (zfNat_mem_natSet.mp hk)))

section Extend

variable (S : Setting V B A e Y)

include S

/-- Conditions can be extended to be defined on a finite set. -/
theorem exists_full (hr : r ∈ Cnd V B A e Y) (F : List ℕ) :
    ∃ s ∈ Cnd V B A e Y, s ⊆ r ∧ Full e s F := by
  obtain ⟨m, hm⟩ := setOf_subset F
  obtain ⟨q, hq, hqr, -, h⟩ := S.exists_fill hr (empty_mem V) (empty_mem V) m
  refine ⟨q, hq, hqr, fun k hk hf ↦ ?_⟩
  exact hf ∅ empty_mem_two ((h _ (hm (zfNat_mem_natSet.mpr hk)) (ZFSet.notMem_empty _)
    (hf.mono hqr)).2 (ZFSet.notMem_empty _))

/-- Extending a condition without values on `F`, so that an open property holds for all extensions
which are defined on `F`. -/
theorem exists_off {σ : Type*} [Preorder σ] {Γ : σ → ZFSet.{u} → Prop} (hr : r ∈ Cnd V B A e Y)
    (hf : Off e r F) (hΓ : ∀ a, ∀ s ∈ Cnd V B A e Y, s ⊆ r → Full e s F →
      ∃ a', a ≤ a' ∧ ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ Γ a' s')
    (hmono : ∀ a a' s s', Γ a s → a ≤ a' → s ∈ Cnd V B A e Y → s ⊆ r → s' ∈ Cnd V B A e Y →
      s' ⊆ s → Γ a' s') (a : σ) :
    ∃ a', a ≤ a' ∧ ∃ t ∈ Cnd V B A e Y, t ⊆ r ∧ Off e t F ∧
      ∀ s ∈ Cnd V B A e Y, s ⊆ t → Full e s F → Γ a' s := by
  obtain ⟨m, hm⟩ := setOf_subset F
  obtain ⟨a', h1, t, ht, h2, h3, h4⟩ := S.exists_decided
    (Γ := fun a s ↦ s ∈ Cnd V B A e Y ∧ s ⊆ r ∧ Γ a s) (p := r) (fun a s hs hsr ↦ by
      obtain ⟨s₁, hs₁, h1, h2⟩ := exists_full S hs F
      obtain ⟨a', ha, s', hs', h3, h4⟩ := hΓ a s₁ hs₁ (fun _ hx ↦ hsr (h1 hx)) h2
      exact ⟨a', ha, s', hs', fun _ hx ↦ h1 (h3 hx), hs', fun _ hx ↦ hsr (h1 (h3 hx)), h4⟩)
    (fun a a' s s' ⟨h1, h2, h3⟩ ha hs' hss ↦
      ⟨hs', fun _ hx ↦ h2 (hss hx), hmono a a' s s' h3 ha h1 h2 hs' hss⟩)
    hr (fun _ h ↦ h) (setOf_mem F) hm (forall_setOf.mpr hf) a
  exact ⟨a', h1, t, ht, h2, forall_setOf.mp h3, fun s hs hst hsF ↦
    (h4 s hs hst (forall_setOf.mpr hsF)).2.2⟩

/-- **Extending a state.** If all extensions of `r` defined on `F` are paired with `u`, then after
extending `r` without values on `F` they are paired with one extension of `u` by a label which is
good for a given requirement. -/
theorem Tab.exists_dcd (h : Tab C Ω (Cnd V B A e Y) T n r) (hr : r ∈ Cnd V B A e Y)
    (hf : Off e r F) (hd : Dcd e (Cnd V B A e Y) T r F u) (hn : n ≤ u.length) (hb : b ∈ Ω)
    (m : ℕ) : ∃ x, Good C b m x ∧ ∃ t ∈ Cnd V B A e Y, t ⊆ r ∧ Off e t F ∧
      Dcd e (Cnd V B A e Y) T t F (u ++ [x]) := by
  let _ : Preorder {x // Good C b m x} :=
    { le := fun x y ↦ Part x.val y.val
      lt := fun x y ↦ Part x.val y.val ∧ ¬ Part y.val x.val
      le_refl := fun x ↦ .refl _
      le_trans := fun _ _ _ h h' ↦ h.trans h' }
  obtain ⟨x₀, hx₀⟩ := exists_good_label C b m
  obtain ⟨x, -, t, ht, h1, h2, h3⟩ := exists_off S (σ := {x // Good C b m x})
    (Γ := fun x s ↦ ZFSet.pair s (nd (u ++ [x.val])) ∈ T) hr hf (fun x s hs hsr hsF ↦ by
      obtain ⟨s', hs', h1, y, hy, h2⟩ := h.ext s hs hsr u hn (hd s hs hsr hsF) b hb m
      obtain ⟨z, hz, h3, h4⟩ := exists_join x.property hy
      exact ⟨⟨z, hz⟩, h3, s', hs', h1, h.last hs' hn h4 h2⟩)
    (fun x y s s' hT hxy hs hsr hs' hss ↦ h.last hs' hn hxy (h.down s hs hsr s' hs' hss _ hT))
    ⟨x₀, hx₀⟩
  exact ⟨x.val, x.property, t, ht, h1, h2, h3⟩

end Extend

end TopologyByExample.Forcing.PartitionQSet
