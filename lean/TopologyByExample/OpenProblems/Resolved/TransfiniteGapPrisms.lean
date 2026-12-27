/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapGerms
public import Mathlib.Topology.Connected.Basic
import Mathlib.Tactic

/-!
# Oriented prisms and the relative cylinder identity

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type}

/-- Evaluation of the signed prism joining f to g. -/
def prism (f g : X → Y) (a : Raw Y) : Raw X
  | [] => 0
  | x :: l => a (f x :: g x :: l.map g) - prism f g (fun w ↦ a (f x :: w)) l

/-- Prism evaluation respects subtraction. -/
theorem prism_sub (f g : X → Y) (a b : Raw Y) :
    prism f g (a - b) = prism f g a - prism f g b := by
  funext l
  induction l generalizing a b with
  | nil => simp [prism]
  | cons x l ih =>
    erw [prism, ih (fun w ↦ a (f x :: w)) (fun w ↦ b (f x :: w))]
    simp only [Pi.sub_apply,prism]
    abel

/-- The alternating signs orient all internal prism faces oppositely. -/
theorem prism_identity (f g : X → Y) (a : Raw Y) (l : List X) :
    diff (prism f g a) l + prism f g (diff a) l = back g a l - back f a l := by
  induction l generalizing a with
  | nil => simp [diff,prism,back]
  | cons x l ih =>
    let b : Raw Y := fun w ↦ a (f x :: w)
    let c : Raw Y := fun w ↦ a (f x :: g x :: w)
    have e : (fun w ↦ prism f g a (x :: w)) = back g c - prism f g b := by
      funext w; rw [prism]; rfl
    have he : (fun w ↦ diff a (f x :: w)) = a - diff b := by
      funext w; rw [diff]; rfl
    rw [diff,e,diff_sub,diff_back,prism,he,prism_sub,diff,diff]
    have h := ih b
    simp only [Pi.sub_apply,back,List.map_cons,b,c] at h ⊢
    grind only

/-- A horizontal slice. -/
def atT (t : I) (x : X) := (x,t)

/-- Slice continuity. -/
theorem time [TopologicalSpace X] (t : I) : Continuous (atT (X := X) t) :=
  continuous_id.prodMk continuous_const

/-- Extend a map over an interval. -/
def cyl (f : X → Y) (p : X × I) := (f p.1,p.2)

/-- Continuity on cylinders. -/
theorem cc [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    Continuous (cyl f) := (hf.comp continuous_fst).prodMk continuous_snd

/-- Naturality of the prism in horizontal variables. -/
theorem prism_back (f : Y → X) (s t : I) (a : Raw (X × I)) :
    back f (prism (atT s) (atT t) a) = prism (atT s) (atT t) (back (cyl f) a) := by
  funext l
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    simp only [back,List.map_cons,prism,List.map_map] at *
    rw [ih (fun w ↦ a (atT s (f x) :: w))]
    rfl

private theorem prism_zero {f g : X → Y} {a : Raw Y} {V : Set Y} (ha : Vanish a V) (l : List X)
    (hf : ∀ x ∈ l, f x ∈ V) (hg : ∀ x ∈ l, g x ∈ V) : prism f g a l = 0 := by
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    have h₁ := hf x List.mem_cons_self
    have h₂ := hg x List.mem_cons_self
    rw [prism, ha _ (inside_cons.mpr ⟨h₁, inside_cons.mpr ⟨h₂, ?_⟩⟩),
      ih (fun w hw ↦ ha _ (inside_cons.mpr ⟨h₁,hw⟩))
        (fun y hy ↦ hf _ (List.mem_cons_of_mem _ hy)) (fun y hy ↦ hg _ (List.mem_cons_of_mem _ hy)),
      sub_zero]
    intro y hy
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    exact hg _ (List.mem_cons_of_mem _ hz)

variable [TopologicalSpace X] [TopologicalSpace Y]

private theorem short [CompactSpace X] {a : Raw (X × I)} (ha : germ a = 0) (t : I) :
    ∀ᶠ s in 𝓝 t, germ (prism (atT t) (atT s) a) = 0 := by
  let W : Set (X × I) :=
    {z | ∃ U ∈ 𝓝 z.1, ∃ V : Set I, t ∈ V ∧ z.2 ∈ V ∧ Vanish a (U ×ˢ V)}
  have hin : univ ×ˢ {t} ⊆ interior W := by
    rintro ⟨p,s⟩ ⟨-,hs⟩
    change s = t at hs
    subst s
    obtain ⟨B,hb,hB⟩ := (germ_zero.mp ha (p,t)).exists_mem_of_smallSets
    obtain ⟨U,hu,V,hv,he⟩ := mem_nhds_prod_iff.mp hb
    refine mem_interior_iff_mem_nhds.mpr <|
      mem_of_superset (prod_mem_nhds (interior_mem_nhds.mpr hu) hv) ?_
    rintro ⟨x,r⟩ ⟨hx,hr⟩
    exact ⟨U, mem_interior_iff_mem_nhds.mp hx, V, mem_of_mem_nhds hv, hr, hB.mono he⟩
  obtain ⟨_,V,_,hv,hu,ht,he⟩ := generalized_tube_lemma isCompact_univ isCompact_singleton
    isOpen_interior hin
  filter_upwards [hv.mem_nhds (ht (mem_singleton t))] with s hs
  apply germ_zero.mpr
  intro p
  obtain ⟨B,hb,C,h₁,h₂,hc⟩ := show (p,s) ∈ W from interior_subset (he ⟨hu (mem_univ _),hs⟩)
  filter_upwards [eventually_smallSets_subset.mpr hb] with U hU l hl
  exact prism_zero hc l (fun x hx ↦ ⟨hU (hl x hx),h₁⟩) (fun x hx ↦ ⟨hU (hl x hx),h₂⟩)

/-- A compact family of pairs of slices can be compared relative to any
finite collection of compact subspaces. -/
theorem ends [CompactSpace X] [CompactSpace Y] {J : Type} [Finite J]
    {f : J → Y → X} (hf : ∀ i, Continuous (f i)) {a : Q (X × I)}
    (ha : D a = 0) (hrel : ∀ i, P (cc (hf i)) a = 0) :
    ∃ b : Q X, D b = P (time 1) a - P (time 0) a ∧ ∀ i, P (hf i) b = 0 := by
  obtain ⟨a,rfl⟩ := rep a
  let E (s t : I) := ∃ b : Q X, D b = P (time t) (germ a) - P (time s) (germ a) ∧
    ∀ i, P (hf i) b = 0
  have near (s : I) : ∀ᶠ t in 𝓝 s, E s t := by
    filter_upwards [short (a := diff a) ha s, eventually_all.mpr
      fun i ↦ short (a := back (cyl (f i)) a) (hrel i) s] with t ht h
    refine ⟨germ (prism (atT s) (atT t) a), ?_, fun i ↦ ?_⟩
    · have e : diff (prism (atT s) (atT t) a) + prism (atT s) (atT t) (diff a) =
          back (atT t) a - back (atT s) a := funext (prism_identity _ _ _)
      rw [D_germ,P_germ,P_germ,← map_sub,← e,map_add,ht,add_zero]
    · rw [P_germ,prism_back]
      exact h i
  have hc : IsClopen {t | E 0 t} := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
      filter_upwards [near s] with t ht
      rintro ⟨b,hb,hr⟩
      obtain ⟨c,hc,hh⟩ := ht
      exact hs ⟨b-c,by rw [map_sub,hb,hc]; abel,fun i ↦ by rw [map_sub,hr,hh,sub_zero]⟩
    · refine isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
      obtain ⟨b,hb,hr⟩ := hs
      filter_upwards [near s] with t ht
      obtain ⟨c,hc,hh⟩ := ht
      exact ⟨b+c,by rw [map_add,hb,hc]; abel,fun i ↦ by rw [map_add,hr,hh,add_zero]⟩
  exact show (1 : I) ∈ {t | E 0 t} from
    (hc.eq_univ ⟨0,(near 0).self_of_nhds⟩).symm.subset (mem_univ _)


/-- Pullback is compatible with equal composite maps. -/
theorem P_eq {f g : X → Y} (hf : Continuous f) (hg : Continuous g) (h : f = g)
    (a : Q Y) : P hf a = P hg a := by subst g; rfl

/-- Comparison without lateral constraints. -/
theorem ends' [CompactSpace X] {a : Q (X × I)} (ha : D a = 0) :
    ∃ b : Q X, D b = P (time 1) a - P (time 0) a := by
  obtain ⟨b,hb,-⟩ := ends (f := fun _ : Empty ↦ @id X) (fun _ ↦ continuous_id)
    ha (fun i ↦ i.elim)
  exact ⟨_,hb⟩

/-- Pull back to the bottom and extend constantly. -/
def floorMap (p : X × I) := (p.1,(0 : I))

/-- Continuity of the retraction. -/
theorem floor_cont : Continuous (floorMap (X := X)) :=
  continuous_fst.prodMk continuous_const

/-- A primitive relative to the bottom and to specified lateral faces. -/
theorem integrate [CompactSpace X] [CompactSpace Y] {J : Type} [Finite J]
    {f : J → Y → X} (hf : ∀ i, Continuous (f i)) {a : Q (X × I)}
    (ha : D a = 0) (hz : P (time 0) a = 0) (hrel : ∀ i, P (cc (hf i)) a = 0) :
    ∃ b : Q (X × I), D b = a ∧ P (time 0) b = 0 ∧ ∀ i, P (cc (hf i)) b = 0 := by
  let H {A : Type} (p : (A × I) × I) := (p.1.1,p.1.2 * p.2)
  have hc {A : Type} [TopologicalSpace A] : Continuous (H (A := A)) := by unfold H; fun_prop
  have hr (i) : P (cc (cc (hf i))) (P hc a) = 0 := by
    rw [PP]
    change P ((cc (hf i)).comp hc) a = 0
    rw [← PP hc (cc (hf i)),hrel,map_zero]
  obtain ⟨b,hb,hs⟩ := ends (fun i ↦ cc (hf i)) (by rw [DP,ha,map_zero]) hr
  have h₁ : H ∘ atT (X := X × I) 1 = id := by ext p <;> simp [H,atT]
  have h₀ : H ∘ atT (X := X × I) 0 = atT 0 ∘ Prod.fst := by ext p <;> simp [H,atT]
  rw [PP,PP,P_eq _ continuous_id h₁,P_eq _ ((time 0).comp continuous_fst) h₀,
    ← PP continuous_fst (time 0),
    hz,map_zero,sub_zero,P_id] at hb
  refine ⟨b - P floor_cont b, ?_, ?_, fun i ↦ ?_⟩
  · rw [map_sub,DP,hb,P_eq floor_cont ((time 0).comp continuous_fst) rfl,
      ← PP continuous_fst (time 0),hz,map_zero,sub_zero]
  · rw [map_sub,PP,P_eq (floor_cont.comp (time 0)) (time 0) rfl,sub_self]
  · rw [map_sub,hs,PP,P_eq (floor_cont.comp (cc (hf i))) ((cc (hf i)).comp floor_cont) rfl,
      ← PP floor_cont (cc (hf i)),hs,map_zero,sub_zero]

/-- The absolute version. -/
theorem integrate' [CompactSpace X] {a : Q (X × I)}
    (ha : D a = 0) (hz : P (time 0) a = 0) :
    ∃ b : Q (X × I), D b = a ∧ P (time 0) b = 0 := by
  obtain ⟨b,hb,he,-⟩ := integrate (f := fun _ : Empty ↦ @id X) (fun _ ↦ continuous_id)
    ha hz (fun i ↦ i.elim)
  exact ⟨_,hb,he⟩

end TopologyByExample.OpenProblems.Resolved.GapProduct
