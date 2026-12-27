/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.ProdCCC
public import TopologyByExample.Forcing.Capture.Iteration.Wide.LocalThin

/-!
# Decorating the vertices by forcing conditions

At a condition forcing that independent sets are countable, give each
vertex a stronger condition. If distinct vertices cannot be adjacent in
a filter containing both of their assigned conditions, the family of
vertices must be countable already in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {Y A E p q r u v x y : ZFSet.{u}}

open CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A set of vertices paired with conditions below `p`. -/
def posts (P : ForcingPoset V) (Y p : ZFSet.{u}) :=
  ZFSet.prod Y (ZFSet.sep (fun q ↦ P.Le q p) P.P)

/-- Membership in the decorated vertex set. -/
theorem mem_posts {P : ForcingPoset V} :
    ZFSet.pair x q ∈ posts P Y p ↔ x ∈ Y ∧ P.Le q p :=
  ZFSet.pair_mem_prod.trans (and_congr_right fun _ ↦
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ h.mem_left))

/-- Internality of the decorated vertex set. -/
theorem posts_mem {P : ForcingPoset V} (hy : Y ∈ V) (hp : p ∈ P.P) : posts P Y p ∈ V := by
  have hm := trans P.P_mem hp
  exact prod_mem hy (sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem)

/-- The underlying vertices differ, and no common extension witnesses adjacency. -/
def Apart (P : ForcingPoset V) (Y E u v : ZFSet.{u}) : Prop :=
  ∀ x ∈ Y, ∀ q ∈ P.P, ∀ y ∈ Y, ∀ r ∈ P.P, u = ZFSet.pair x q → v = ZFSet.pair y r →
    x ≠ y ∧ ∀ b ∈ P.P, P.Le b q → P.Le b r → ¬ At E b (ZFSet.pair x y)

/-- The incompatibility test is internal. -/
theorem apart_def (P : ForcingPoset V) (hy : Y ∈ V) (he : E ∈ V) :
    Definable2 V (Apart P Y E) := by
  have hP := P.P_mem
  unfold Apart At
  zfdef [definable_le P]

/-- Sparsity of the event graph ensures thinness of the decorated ground relation. -/
theorem ground_thin {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P) (hy : Y ∈ M.carrier)
    (he : Code P (ZFSet.prod Y Y) E)
    (hs : ∀ G (hG : IsGeneric P G), p ∈ G → NoClique (M.extend _ hG).carrier Y E G) :
    Thin M.carrier (posts P Y p) (Apart P Y E) := by
  intro A hA hA' ha
  have hP := P.P_mem
  have hh {x q} (h : ZFSet.pair x q ∈ A) := mem_posts.mp (hA' h)
  have hd {x q y r} (h : ZFSet.pair x q ∈ A) (h' : ZFSet.pair y r ∈ A)
      (hn : ZFSet.pair x q ≠ ZFSet.pair y r) :=
    ha _ h _ h' hn x (hh h).1 q (hh h).2.mem_left y (hh h').1 r (hh h').2.mem_left rfl rfl
  let R (r x : ZFSet.{u}) := ∃ q ∈ P.P, ZFSet.pair x q ∈ A ∧ P.Le r q
  have hR : Definable2 M.carrier R := by unfold R; zfdef [definable_le P]
  obtain ⟨B, hB, -, hcnt, hsub⟩ := Boolean.Reading.possible_of_ccc hc hy hR (by
    rintro r b h x ⟨q, hq, hx, hl⟩
    exact ⟨_, hq, hx, h.trans hl⟩) (by
      intro G hG
      let W := M.extend _ hG
      have hV : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
      have hAg := hV hA
      have hg : genericSet P G ∈ W.carrier := genericSet_mem_genericExtension _ hG.toIsFilter
      let D := ZFSet.sep (fun x ↦ ∃ q ∈ genericSet P G, ZFSet.pair x q ∈ A) Y
      have hm : D ∈ W.carrier := sep_mem_of_definable (by zfdef) (hV hy)
      have hm' {x} (hx : x ∈ D) : ∃ q ∈ G, ZFSet.pair x q ∈ A := by
        obtain ⟨-, q, hq, h⟩ := ZFSet.mem_sep.mp hx
        exact ⟨_, (mem_genericSet hG.subset).mp hq, h⟩
      refine ⟨D, hm, ZFSet.sep_subset, ?_, ?_⟩
      · rcases ZFSet.eq_empty_or_nonempty D with h | ⟨x, hx⟩
        · exact h ▸ isCountableIn_empty
        obtain ⟨q, hq, h⟩ := hm' hx
        have hpg := hG.upward hq (hh h).2.mem_right (hh h).2
        refine hs G hG hpg D hm ZFSet.sep_subset ?_
        rintro x hx y hy hn ⟨a, hag, hax⟩
        obtain ⟨q, hq, h⟩ := hm' hx
        obtain ⟨r, hr, h'⟩ := hm' hy
        obtain ⟨b, hb, hbq, hbr⟩ := hG.directed hq hr
        obtain ⟨c, hc, hcb, hca⟩ := hG.directed hb hag
        exact (hd h h' (fun h ↦ hn (ZFSet.pair_inj.mp h).1)).2 c (hG.subset hc)
          (hcb.trans hbq) (hcb.trans hbr) (he.down hca hax)
      · rintro r hr x hx ⟨q, hq, h, hl⟩
        exact ZFSet.mem_sep.mpr ⟨hx, q, (mem_genericSet hG.subset).mpr (hG.upward hr hq hl), h⟩)
  refine SouslinPair.countable_of_relation hA hB hcnt
    (R := fun u x ↦ ∃ q ∈ P.P, u = ZFSet.pair x q) (by zfdef) ?_ ?_
  · intro u hu
    obtain ⟨x, hx, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hA' hu)
    have hq' := (ZFSet.mem_sep.mp hq).1
    exact ⟨x, hsub q hq' x hx ⟨q, hq', hu, P.le_refl _ hq'⟩, q, hq', rfl⟩
  rintro u hu v hv x _ ⟨q, -, rfl⟩ ⟨r, -, rfl⟩
  by_contra hn
  exact (hd hu hv hn).1 rfl

end TopologyByExample.Forcing.CaptureWide
