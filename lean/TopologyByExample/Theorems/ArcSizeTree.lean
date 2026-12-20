/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcHulls
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.Linarith

/-!
# Trees with discrete endpoints and arbitrary branching

A family of incomparable nonempty sets of words covering the word space specifies
which rays approach which labels. Distinct labels then lie in a Hausdorff union of
two rays. An infinite alphabet suffices to bound the size of each level strictly
below the endpoints, where only finitely many letters have been read.

Adapted from `BranchEndpoints`, written by Codex (OpenAI's AI model, GPT-6) working
under the direction of Evgenii Pavlov. This version was written by Codex (OpenAI's
AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.ArcSize

/-- The permitted words at each label are nonempty, cover word space and form
an antichain under inclusion. -/
structure Directions (A L : Type) where
  /-- A word coding a ray and a label for its endpoint. -/
  permits : L → (ℕ → A) → Prop
  /-- Each word belongs to at least one label. -/
  cover : ∀ b, ∃ x, permits x b
  /-- Each label has a word. -/
  live : ∀ x, ∃ b, permits x b
  /-- Each label has a word excluded by any given different label. -/
  separates : ∀ x y, x ≠ y → ∃ b, permits x b ∧ ¬ permits y b

namespace Directions

variable {A L : Type}

open Classical in
private noncomputable def branch (b : ℕ → A) (t : I) (i : ℕ × A) : ℝ :=
  if b i.1 = i.2 then max 0 (t.val - (i.1 : ℝ) * (1 - t.val)) else 0

private theorem continuous_branch (b : ℕ → A) (i : ℕ × A) :
    Continuous fun t ↦ branch b t i := by
  unfold branch
  split <;> fun_prop

private theorem branch_one {b c : ℕ → A} (h : branch b 1 = branch c 1) : b = c := by
  funext n
  by_contra hne
  have he := congrFun h (n, c n)
  simp [branch, hne] at he

private structure Node (A : Type) where
  t : I
  lt : t < 1
  v : ℕ × A → ℝ
  repr : ∃ b, v = branch b t

private inductive Point (p : Directions A L)
  | node : Node A → Point p
  | tip : L → Point p

variable (p : Directions A L)

private noncomputable def ray (x : L) (b : ℕ → A) (t : I) : Point p :=
  if h : t = 1 then .tip x
  else .node ⟨t, unitInterval.lt_one_iff_ne_one.mpr h, branch b t, b, rfl⟩

@[simp] private theorem ray_end (x : L) (b : ℕ → A) : ray p x b 1 = .tip x := by
  simp [ray]

private theorem ray_root (x y : L) (b c : ℕ → A) : ray p x b 0 = ray p y c 0 := by
  have he : branch b 0 = branch c 0 := by
    funext i
    simp [branch]
  simp [ray, he]

private noncomputable def height {p : Directions A L} : Point p → I
  | .node a => a.t
  | .tip _ => 1

private noncomputable def coord {p : Directions A L} (n : ℕ × A) : Point p → ℝ
  | .node a => (1 - a.t.val) * a.v n
  | .tip _ => 0

@[simp] private theorem height_ray (x : L) (b : ℕ → A) (t : I) :
    height (ray p x b t) = t := by
  by_cases h : t = 1 <;> simp [ray, h, height]

private instance : TopologicalSpace (Point p) where
  IsOpen U := ∀ x b, p.permits x b → IsOpen (ray p x b ⁻¹' U)
  isOpen_univ := fun _ _ _ ↦ isOpen_univ
  isOpen_inter _ _ h g := fun x b hp ↦ (h x b hp).inter (g x b hp)
  isOpen_sUnion S h := by
    rw [sUnion_eq_iUnion]
    intro x b hp
    rw [preimage_iUnion]
    exact isOpen_iUnion fun s ↦ (h _ s.property) x b hp

private theorem continuous_ray {x : L} {b : ℕ → A} (h : p.permits x b) :
    Continuous (ray p x b) :=
  continuous_def.mpr fun _ hu ↦ hu x b h

private theorem continuous_of_rays {Y : Type} [TopologicalSpace Y] (f : Point p → Y)
    (hr : ∀ x b, p.permits x b → Continuous (f ∘ ray p x b)) : Continuous f :=
  continuous_def.mpr fun _ hu x b h ↦ hu.preimage (hr x b h)

private theorem continuous_height : Continuous (height : Point p → I) := by
  apply p.continuous_of_rays
  intro x b _
  simp only [Function.comp_def, height_ray]
  exact continuous_id

private theorem continuous_coord (n : ℕ × A) : Continuous (coord n : Point p → ℝ) := by
  apply p.continuous_of_rays
  intro x b _
  have he : coord n ∘ ray p x b = fun t : I ↦ (1 - t.val) * branch b t n := by
    funext t
    by_cases h : t = 1 <;> simp [ray, h, coord]
  rw [he]
  exact (continuous_const.sub continuous_subtypeVal).mul (continuous_branch b n)

private theorem tip_embedding [TopologicalSpace L] [DiscreteTopology L] :
    IsClosedEmbedding (Point.tip : L → Point p) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    continuous_of_discreteTopology (fun _ _ ↦ Point.tip.inj) ?_
  intro S _
  apply isOpen_compl_iff.mp
  intro x b _
  rw [preimage_compl]
  apply isOpen_compl_iff.mpr
  apply Set.Finite.isClosed
  apply (finite_singleton (1 : I)).subset
  rintro t ⟨y, _, he⟩
  exact (height_ray _ _ _ _).symm.trans (congrArg height he.symm)

private def avoids (b : ℕ → A) : Set (Point p) :=
  {z | match z with
    | .tip x => ¬ p.permits x b
    | .node a => a.v ≠ branch b a.t}

private theorem open_avoids (b : ℕ → A) : IsOpen (avoids p b) := by
  intro y c hc
  have ho : IsOpen {t | branch c t ≠ branch b t} :=
    isOpen_ne_fun (continuous_pi (continuous_branch c)) (continuous_pi (continuous_branch b))
  by_cases hb : p.permits y b
  · have he : ray p y c ⁻¹' avoids p b = {t | branch c t ≠ branch b t} ∩ {1}ᶜ := by
      ext t
      by_cases ht : t = 1 <;> simp [ray, ht, avoids, hb]
    rw [he]
    exact ho.inter isOpen_compl_singleton
  have he : ray p y c ⁻¹' avoids p b = {t | branch c t ≠ branch b t} := by
    ext t
    by_cases ht : t = 1
    · subst t
      have hne : branch c 1 ≠ branch b 1 := fun e ↦ hb (branch_one e ▸ hc)
      simp [ray, avoids, hb, hne]
    simp [ray, ht, avoids]
  rwa [he]

private theorem not_avoids {x : L} {b : ℕ → A} (h : p.permits x b) (t : I) :
    ray p x b t ∉ avoids p b := by
  by_cases ht : t = 1 <;> simp [ray, ht, avoids, h]

private theorem repr (z : Point p) : ∃ x b t, p.permits x b ∧ z = ray p x b t := by
  cases z with
  | node a =>
    obtain ⟨b, he⟩ := a.repr
    obtain ⟨x, hx⟩ := p.cover b
    refine ⟨x, b, a.t, hx, ?_⟩
    obtain ⟨t, hl, v, _⟩ := a
    simpa [ray, hl.ne] using (show v = branch b t from he)
  | tip x =>
    obtain ⟨b, hb⟩ := p.live x
    exact ⟨x, b, 1, hb, (ray_end _ _ _).symm⟩

private theorem pair (z w : Point p) (hne : z ≠ w) :
    ∃ x y b c s t, p.permits x b ∧ p.permits y c ∧ z = ray p x b s ∧ w = ray p y c t ∧
      (s = 1 → t = 1 → ¬ p.permits x c ∧ ¬ p.permits y b) := by
  by_cases ht : height z = 1 ∧ height w = 1
  · have tip {u : Point p} (h : height u = 1) : ∃ x, u = .tip x := by
      cases u with
      | node a => exact (a.lt.ne h).elim
      | tip x => exact ⟨x, rfl⟩
    obtain ⟨x, rfl⟩ := tip ht.1
    obtain ⟨y, rfl⟩ := tip ht.2
    have hxy : x ≠ y := fun h ↦ hne (congrArg Point.tip h)
    obtain ⟨b, hb, hby⟩ := p.separates x y hxy
    obtain ⟨c, hc, hcx⟩ := p.separates y x hxy.symm
    exact ⟨x, y, b, c, 1, 1, hb, hc, (ray_end ..).symm, (ray_end ..).symm,
      fun _ _ ↦ ⟨hcx, hby⟩⟩
  obtain ⟨x, b, s, hx, rfl⟩ := p.repr z
  obtain ⟨y, c, t, hy, rfl⟩ := p.repr w
  exact ⟨x, y, b, c, s, t, hx, hy, rfl, rfl, fun hs ht' ↦
    (ht ⟨(height_ray _ _ _ _).trans hs, (height_ray _ _ _ _).trans ht'⟩).elim⟩

private theorem t2_part {S : Set (Point p)}
    (sep : ∀ x y, Point.tip x ∈ S → Point.tip y ∈ S → x ≠ y →
      ∃ U V : Set (Point p), IsOpen U ∧ IsOpen V ∧ Point.tip x ∈ U ∧ Point.tip y ∈ V ∧
        ∀ r ∈ S, r ∈ U → r ∉ V) : T2Space S := by
  refine ⟨fun r q hne ↦ ?_⟩
  have pull {Y : Type} [TopologicalSpace Y] [T2Space Y] (f : Point p → Y) (hf : Continuous f)
      (hn : f r ≠ f q) :
      ∃ U V : Set S, IsOpen U ∧ IsOpen V ∧ r ∈ U ∧ q ∈ V ∧ Disjoint U V := by
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation hn
    have hg := hf.comp (continuous_subtypeVal (p := (· ∈ S)))
    exact ⟨_, _, hu.preimage hg, hv.preimage hg, hp, hq, hd.preimage _⟩
  by_cases eh : height r.val = height q.val
  swap
  · exact pull _ (continuous_height p) eh
  by_cases ev : ∀ i, coord i r.val = coord i q.val
  swap
  · obtain ⟨i, hi⟩ := not_forall.mp ev
    exact pull _ (continuous_coord p i) hi
  rcases r with ⟨a | x, hp⟩ <;> rcases q with ⟨b | y, hq⟩
  · obtain ⟨t, ht, u, _⟩ := a
    obtain ⟨r, _, v, _⟩ := b
    change t = r at eh
    subst r
    have huv : u = v := funext fun i ↦
      mul_left_cancel₀ (sub_ne_zero.mpr (fun e ↦ ht.ne (Subtype.ext e.symm))) (ev i)
    subst v
    exact (hne rfl).elim
  · exact (a.lt.ne eh).elim
  · exact (b.lt.ne eh.symm).elim
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    sep x y hp hq (fun e ↦ hne (Subtype.ext (congrArg Point.tip e)))
  exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hx, hy,
    disjoint_left.mpr fun z hz ↦ hd z z.property hz⟩

private noncomputable def stem (x : L) (b : ℕ → A) (s : I) : Set (Point p) :=
  ray p x b '' Icc 0 s

private theorem tip_stem {x y b s} (h : Point.tip y ∈ stem p x b s) : y = x ∧ s = 1 := by
  obtain ⟨t, ht, he⟩ := h
  have ht' : t = 1 := (height_ray p _ _ _).symm.trans (congrArg height he)
  subst t
  exact ⟨Point.tip.inj (he.symm.trans (ray_end p x b)), le_antisymm le_top ht.2⟩

private theorem joined_stem {x b} (hb : p.permits x b) (s : I) :
    JoinedIn (stem p x b s) (ray p x b 0) (ray p x b s) := by
  let f : I → Point p := fun t ↦ ray p x b (t * s)
  have hf : Continuous f := (continuous_ray p hb).comp (continuous_id.mul continuous_const)
  refine ⟨⟨⟨f, hf⟩, by simp [f], by simp [f]⟩, fun t ↦ ⟨t * s, ⟨bot_le, ?_⟩, rfl⟩⟩
  change t.val * s.val ≤ s.val
  exact mul_le_of_le_one_left s.property.1 t.property.2

private theorem arcs : ArcConnectedSpace (Point p) := by
  refine ⟨fun z w hne ↦ ?_⟩
  obtain ⟨x, y, b, c, s, t, hb, hc, rfl, rfl, hst⟩ := pair p z w hne
  let S := stem p x b s ∪ stem p y c t
  have hD (r : Point p) (hp : r ∈ S) (h : r ∈ avoids p c) : r ∉ avoids p b := by
    rcases hp with ⟨r, _, rfl⟩ | ⟨r, _, rfl⟩
    · exact not_avoids p hb _
    · exact (not_avoids p hc _ h).elim
  have : T2Space S := by
    apply t2_part p
    intro u v hu hv hne'
    rcases hu with hu | hu <;> rcases hv with hv | hv
    · exact (hne' ((tip_stem p hu).1.trans (tip_stem p hv).1.symm)).elim
    · obtain ⟨rfl, hs⟩ := tip_stem p hu
      obtain ⟨rfl, ht⟩ := tip_stem p hv
      exact ⟨_, _, open_avoids p c, open_avoids p b, (hst hs ht).1, (hst hs ht).2, hD⟩
    · obtain ⟨rfl, ht⟩ := tip_stem p hu
      obtain ⟨rfl, hs⟩ := tip_stem p hv
      exact ⟨_, _, open_avoids p b, open_avoids p c, (hst hs ht).2, (hst hs ht).1,
        fun r hp hv hu ↦ hD r hp hu hv⟩
    exact (hne' ((tip_stem p hu).1.trans (tip_stem p hv).1.symm)).elim
  have hz : JoinedIn S (ray p x b s) (ray p x b 0) :=
    (joined_stem p hb s).symm.mono subset_union_left
  have hw : JoinedIn S (ray p y c 0) (ray p y c t) :=
    (joined_stem p hc t).mono subset_union_right
  rw [ray_root p x y b c] at hz
  obtain ⟨r⟩ := (hz.trans hw).joined_subtype
  obtain ⟨q, hq, _⟩ := PathLoopErasure.path_contains_injective r
    (fun he ↦ hne (congrArg Subtype.val he))
  exact ⟨q.map continuous_subtypeVal,
    IsEmbedding.subtypeVal.comp (q.continuous.isClosedEmbedding hq).isEmbedding⟩

private theorem level_size [Infinite A] (r : ℝ) :
    #{z : Point p | (height z).val = r ∧ r < 1} ≤ #A := by
  by_cases hr : r < 1
  swap
  · simp [hr]
  obtain ⟨n, hn⟩ := exists_nat_gt (r / (1 - r))
  have he {z : Node A} (hp : z.t.val = r) (b : ℕ → A) (i : ℕ × A) (hi : n ≤ i.1) :
      branch b z.t i = 0 := by
    have h : r ≤ (i.1 : ℝ) * (1 - r) :=
      ((div_lt_iff₀ (sub_pos.mpr hr)).mp
        (hn.trans_le (Nat.cast_le.mpr hi))).le
    simp [branch, hp, max_eq_left (sub_nonpos.mpr h)]
  let S := {z : Point p | (height z).val = r ∧ r < 1}
  have repr' (z : S) : ∃ q : Node A, z.val = .node q := by
    obtain ⟨q | x, hp⟩ := z
    · exact ⟨q, rfl⟩
    · exact (hr.ne (show r = 1 from hp.1.symm)).elim
  choose q hq using repr'
  choose b hb using fun z ↦ (q z).repr
  have hheight (z : S) : (q z).t.val = r := by
    have h := z.property.1
    rw [hq] at h
    exact h
  let code (z : S) : Fin n → A := fun i ↦ b z i
  have hi : Function.Injective code := by
    intro z z' e
    have ht : (q z).t = (q z').t := Subtype.ext ((hheight z).trans (hheight z').symm)
    have hv : (q z).v = (q z').v := by
      rw [hb, hb]
      funext i
      by_cases hil : i.1 < n
      · have eq : b z i.1 = b z' i.1 := congrFun e ⟨i.1, hil⟩
        by_cases h : b z i.1 = i.2
        · have h' : b z' i.1 = i.2 := eq.symm.trans h
          simp [branch, h, h', ht]
        · have h' : b z' i.1 ≠ i.2 := fun e ↦ h (eq.trans e)
          simp [branch, h, h']
      · have h' := not_lt.mp hil
        rw [he (hheight z) _ _ h', he (hheight z') _ _ h']
    apply Subtype.ext
    rw [hq, hq]
    apply congrArg Point.node
    generalize q z = a, q z' = b at ht hv ⊢
    cases a
    cases b
    cases ht
    cases hv
    rfl
  refine (mk_le_of_injective hi).trans ?_
  simpa using power_nat_le (n := n) (aleph0_le_mk A)

private theorem dispersion [Infinite A] :
    ∃ D : Set (Point p), #D ≤ #A ∧ IsTotallyDisconnected Dᶜ := by
  let D := ⋃ q : ℚ, {z : Point p | (height z).val = q ∧ (q : ℝ) < 1}
  refine ⟨D, (mk_iUnion_le _).trans ?_, ?_⟩
  · have h := aleph0_le_mk A
    exact (mul_le_mul' ((mk_le_aleph0 (α := ℚ)).trans h)
      (ciSup_le fun i : ℚ ↦ p.level_size i)).trans_eq (mul_eq_self h)
  intro W hw hc
  have hle {x y : Point p} (hx : x ∈ W) (hy : y ∈ W) :
      (height x).val ≤ (height y).val := by
    by_contra! h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    obtain ⟨z, hz, hz'⟩ := hc.intermediate_value hy hx
      (continuous_subtypeVal.comp p.continuous_height).continuousOn (show (q : ℝ) ∈ _ from
        ⟨hq.le, hq'.le⟩)
    exact hw hz (mem_iUnion.mpr ⟨q, hz', hq'.trans_le (height x).property.2⟩)
  intro x hx y hy
  have hh {z : Point p} (hz : z ∈ W) : height z = height x :=
    Subtype.ext (le_antisymm (hle hz hx) (hle hx hz))
  by_cases ht : height x = 1
  · let : TopologicalSpace L := ⊥
    have : DiscreteTopology L := ⟨rfl⟩
    have hsub : W ⊆ Point.tip '' Set.univ := by
      rintro (z | a) hz
      · exact (z.lt.ne ((hh hz).trans ht)).elim
      exact ⟨a, mem_univ _, rfl⟩
    exact (p.tip_embedding.isEmbedding.isTotallyDisconnected_image.mpr
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)) _ hsub hc hx hy
  have hcoord (n : ℕ × A) : coord n x = coord n y := by
    let t := (height x).val
    let r := (1 - t) * max 0 (t - (n.1 : ℝ) * (1 - t))
    have hsub : coord n '' W ⊆ ({0, r} : Set ℝ) := by
      rintro _ ⟨z, hz, rfl⟩
      have he := hh hz
      cases z with
      | tip a => exact (ht he.symm).elim
      | node a =>
        obtain ⟨b, hb⟩ := a.repr
        change a.t = height x at he
        simp only [coord, hb, he, branch]
        split
        · exact Or.inr rfl
        · simp
    exact (Set.finite_singleton r |>.insert (0 : ℝ)).countable.isTotallyDisconnected
      _ hsub (hc.image _ (p.continuous_coord n).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have he := hh hy
  cases x with
  | tip a => exact (ht rfl).elim
  | node a =>
    cases y with
    | tip b => exact (ht he.symm).elim
    | node b =>
      obtain ⟨t, h, v, _⟩ := a
      obtain ⟨t', _, v', _⟩ := b
      change t' = t at he
      subst t'
      have hva : v = v' := funext fun n ↦
        mul_left_cancel₀ (sub_ne_zero.mpr (fun e ↦ h.ne (Subtype.ext e.symm))) (hcoord n)
      subst v'
      rfl

private theorem hausdorff (f : L → ℕ → A) (hf : Function.Injective f)
    (hp : ∀ x b, p.permits x b → b = f x) : T2Space (Point p) := by
  let g (z : Point p) : ℕ × A → ℝ :=
    match z with
    | .node a => a.v
    | .tip x => branch (f x) 1
  have hg : Continuous g := by
    apply p.continuous_of_rays
    intro x b hb
    have he : g ∘ ray p x b = branch b := by
      funext t
      by_cases ht : t = 1
      · subst t
        rw [Function.comp_apply, ray_end, hp x b hb]
      · simp [g, ray, ht]
    rw [he]
    exact continuous_pi (continuous_branch b)
  apply T2Space.of_injective_continuous
    (f := fun z : Point p ↦ (height z, g z)) _ (p.continuous_height.prodMk hg)
  rintro (a | x) (b | y) h
  · obtain ⟨t, ht, v, _⟩ := a
    obtain ⟨s, hs, u, _⟩ := b
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (show (t, v) = (s, u) from h)
    rfl
  · exact (a.lt.ne (congrArg Prod.fst h)).elim
  · exact (b.lt.ne (congrArg Prod.fst h.symm)).elim
  · exact congrArg Point.tip (hf (branch_one (congrArg Prod.snd h)))

/-- An infinite alphabet and a family of permitted directions realise the labels
as a closed discrete subspace in an arc-connected space with a dispersion set no
larger than the alphabet. Singleton permission sets give a Hausdorff example. -/
theorem realize [Infinite A] [TopologicalSpace L] [DiscreteTopology L] :
    ∃ (X : Type) (_ : TopologicalSpace X), ArcConnectedSpace X ∧
      (∃ D : Set X, #D ≤ #A ∧ IsTotallyDisconnected Dᶜ) ∧
      (∃ i : L → X, IsClosedEmbedding i) ∧
      ((∃ f : L → ℕ → A, Function.Injective f ∧ ∀ x b, p.permits x b → b = f x) →
        T2Space X) := by
  refine ⟨Point p, inferInstance, p.arcs, p.dispersion, ⟨_, p.tip_embedding⟩, ?_⟩
  rintro ⟨f, hf, hp⟩
  exact p.hausdorff f hf hp

end Directions

end TopologyByExample.ArcSize
