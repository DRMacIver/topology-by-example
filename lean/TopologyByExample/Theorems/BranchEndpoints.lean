/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.Linarith

/-!
# A tree with many endpoints and a countable dispersion set

The tree has two possible values at coordinate n, which begins to branch
at height n/(n+1). The height runs from zero to one. Below height one each
level is finite. An endpoint prescribes one of two directions for every
infinite binary word. Each direction defines a ray, and every ray that
the endpoint permits converges to it. Neighbourhoods at height one are
tested along all these rays.

Distinct endpoints disagree at some word. The corresponding two rays
span a Hausdorff path-connected subspace, giving an embedded arc.
Deleting the levels of rational height below one leaves a totally
disconnected space. At the top there is both a Cantor cube and a closed
discrete subspace of cardinality two to the continuum.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.BranchEndpoints

private abbrev Word := ℕ → Bool
private abbrev Cube := Word → Bool

private structure Code where
  bits : Cube

private instance : TopologicalSpace Code := ⊥
private instance : DiscreteTopology Code := ⟨rfl⟩

private abbrev Label := Cube × Code

private def tail (b : Word) : Word := fun n ↦ b (n + 2)

private def choice (b : Word) (x : Label) : Bool :=
  if b 1 then x.1 (tail b) else x.2.bits (tail b)

private def Permits (x : Label) (b : Word) : Prop := choice b x = b 0

private theorem continuous_choice (b : Word) : Continuous (choice b) := by
  unfold choice
  by_cases h : b 1 = true
  · simp only [ite_eq_left h]
    exact
      ((continuous_apply (tail b) : Continuous (fun x : Cube ↦ x (tail b))).comp
        (continuous_fst (Y := Code)))
  simp only [ite_eq_right h]
  exact (continuous_of_discreteTopology (f := fun x : Code ↦ x.bits (tail b))).comp
    continuous_snd

private theorem exists_permits (b : Word) : ∃ x, Permits x b := by
  exact ⟨(fun _ ↦ b 0, ⟨fun _ ↦ b 0⟩), by simp [Permits, choice]⟩

private def encode (c i : Bool) (w : Word) : Word
  | 0 => c
  | 1 => i
  | n + 2 => w n

private theorem separates {x y : Label} (hne : x ≠ y) :
    ∃ b c, Permits x b ∧ Permits y c ∧ ¬ Permits x c ∧ ¬ Permits y b := by
  by_cases he : x.1 = y.1
  · have h : x.2.bits ≠ y.2.bits := by
      intro h
      apply hne
      refine Prod.ext he ?_
      exact congrArg Code.mk h
    obtain ⟨w, hw⟩ := not_forall.mp (mt funext h)
    refine ⟨encode (x.2.bits w) false w, encode (y.2.bits w) false w, rfl, rfl, hw,
      fun he ↦ hw he.symm⟩
  obtain ⟨w, hw⟩ := not_forall.mp (mt funext he)
  exact ⟨encode (x.1 w) true w, encode (y.1 w) true w, rfl, rfl, hw,
      fun he ↦ hw he.symm⟩

private noncomputable def branch (b : Word) (t : I) (n : ℕ) : ℝ :=
  if b n then max 0 (t.val - (n : ℝ) * (1 - t.val)) else 0

private theorem continuous_branch (b : Word) (n : ℕ) :
    Continuous fun t ↦ branch b t n := by
  unfold branch
  split <;> fun_prop

private theorem branch_one {b c : Word} (h : branch b 1 = branch c 1) : b = c := by
  funext n
  have he := congrFun h n
  cases hb : b n <;> cases hc : c n <;> simp [branch, hb, hc] at he ⊢

private structure Node where
  t : I
  lt : t < 1
  v : ℕ → ℝ
  repr : ∃ b, v = branch b t

private inductive Point
  | node : Node → Point
  | tip : Label → Point

private noncomputable def ray (x : Label) (b : Word) (t : I) : Point :=
  if h : t = 1 then .tip x
  else .node ⟨t, unitInterval.lt_one_iff_ne_one.mpr h, branch b t, b, rfl⟩

@[simp] private theorem ray_end (x : Label) (b : Word) : ray x b 1 = .tip x := by
  simp [ray]

private theorem ray_root (x y : Label) (b c : Word) : ray x b 0 = ray y c 0 := by
  have he : branch b 0 = branch c 0 := by
    funext n
    simp [branch]
  simp [ray, he]

private noncomputable def height : Point → I
  | .node p => p.t
  | .tip _ => 1

private noncomputable def coord (n : ℕ) : Point → ℝ
  | .node p => (1 - p.t.val) * p.v n
  | .tip _ => 0

@[simp] private theorem height_ray (x : Label) (b : Word) (t : I) :
    height (ray x b t) = t := by
  by_cases h : t = 1 <;> simp [ray, h, height]

private instance : TopologicalSpace Point where
  IsOpen U := IsOpen (Point.tip ⁻¹' U) ∧ ∀ x b, Permits x b → IsOpen (ray x b ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, fun x b hp ↦ (h.2 x b hp).inter (g.2 x b hp)⟩
  isOpen_sUnion S h := by
    rw [sUnion_eq_iUnion]
    exact ⟨by rw [preimage_iUnion]; exact isOpen_iUnion fun s ↦ (h _ s.property).1,
      fun x b hp ↦ by
        rw [preimage_iUnion]
        exact isOpen_iUnion fun s ↦ (h _ s.property).2 x b hp⟩

private theorem continuous_ray {x : Label} {b : Word} (h : Permits x b) :
    Continuous (ray x b) :=
  continuous_def.mpr fun _ hu ↦ hu.2 x b h

private theorem continuous_of_rays {Y : Type} [TopologicalSpace Y] (f : Point → Y)
    (ht : Continuous (f ∘ Point.tip)) (hr : ∀ x b, Continuous (f ∘ ray x b)) :
    Continuous f :=
  continuous_def.mpr fun _ hu ↦ ⟨hu.preimage ht, fun x b _ ↦ hu.preimage (hr x b)⟩

private theorem continuous_height : Continuous height := by
  apply continuous_of_rays _ continuous_const
  intro x b
  simp only [Function.comp_def, height_ray]
  exact continuous_id

private theorem continuous_coord (n : ℕ) : Continuous (coord n) := by
  apply continuous_of_rays _ continuous_const
  intro x b
  have he : coord n ∘ ray x b = fun t : I ↦ (1 - t.val) * branch b t n := by
    funext t
    by_cases h : t = 1 <;> simp [ray, h, coord]
  rw [he]
  exact (continuous_const.sub continuous_subtypeVal).mul (continuous_branch b n)

private theorem tip_embedding : IsClosedEmbedding Point.tip := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ ↦ Point.tip.inj) ?_
  intro S hs
  refine isOpen_compl_iff.mp ⟨?_, fun x b _ ↦ ?_⟩
  · have hti : Function.Injective Point.tip := fun _ _ ↦ Point.tip.inj
    rw [preimage_compl, preimage_image_eq _ hti]
    exact hs.isOpen_compl
  · rw [preimage_compl]
    apply isOpen_compl_iff.mpr
    apply Set.Finite.isClosed
    apply (finite_singleton (1 : I)).subset
    rintro t ⟨y, _, he⟩
    exact (height_ray _ _ t).symm.trans (congrArg height he.symm)

private def avoids (b : Word) : Set Point :=
  {z | match z with
    | .tip x => ¬ Permits x b
    | .node a => a.v ≠ branch b a.t}

private theorem open_avoids (b : Word) : IsOpen (avoids b) := by
  refine ⟨(isOpen_ne_fun (continuous_choice b) continuous_const), ?_⟩
  intro y c hc
  have ho : IsOpen {t | branch c t ≠ branch b t} :=
    isOpen_ne_fun (continuous_pi (continuous_branch c)) (continuous_pi (continuous_branch b))
  by_cases hb : Permits y b
  · have he : ray y c ⁻¹' avoids b = {t | branch c t ≠ branch b t} ∩ {1}ᶜ := by
      ext t
      by_cases ht : t = 1 <;> simp [ray, ht, avoids, hb]
    rw [he]
    exact ho.inter isOpen_compl_singleton
  have he : ray y c ⁻¹' avoids b = {t | branch c t ≠ branch b t} := by
    ext t
    by_cases ht : t = 1
    · subst t
      have hne : branch c 1 ≠ branch b 1 := fun e ↦ hb (branch_one e ▸ hc)
      simp [avoids, hb, hne]
    simp [ray, ht, avoids]
  rwa [he]

private theorem not_avoids {x : Label} {b : Word} (h : Permits x b) (t : I) :
    ray x b t ∉ avoids b := by
  by_cases ht : t = 1 <;> simp [ray, ht, avoids, h]

private theorem node_eq {p : Node} {x : Label} {b : Word} (he : p.v = branch b p.t) :
    ray x b p.t = .node p := by
  obtain ⟨t, hl, v, _⟩ := p
  change v = branch b t at he
  subst v
  simp [ray, hl.ne]

private theorem repr (z : Point) : ∃ x b t, Permits x b ∧ z = ray x b t := by
  cases z with
  | node p =>
    obtain ⟨b, he⟩ := p.repr
    obtain ⟨x, hx⟩ := exists_permits b
    exact ⟨x, b, _, hx, (node_eq he).symm⟩
  | tip x =>
    let w : Word := fun _ ↦ false
    exact ⟨x, encode (x.1 w) true w, 1, rfl, (ray_end _ _).symm⟩

private theorem pair (z w : Point) (hne : z ≠ w) :
    ∃ x y b c s t, Permits x b ∧ Permits y c ∧ z = ray x b s ∧ w = ray y c t ∧
      (s = 1 → t = 1 → ¬ Permits x c ∧ ¬ Permits y b) := by
  by_cases ht : height z = 1 ∧ height w = 1
  · have tip {u : Point} (h : height u = 1) : ∃ x, u = .tip x := by
      cases u with
      | node p => exact (p.lt.ne h).elim
      | tip x => exact ⟨x, rfl⟩
    obtain ⟨x, rfl⟩ := tip ht.1
    obtain ⟨y, rfl⟩ := tip ht.2
    obtain ⟨b, c, hb, hc, hbc⟩ := separates (fun h ↦ hne (congrArg Point.tip h))
    exact ⟨x, y, b, c, 1, 1, hb, hc, (ray_end _ _).symm, (ray_end _ _).symm, fun _ _ ↦ hbc⟩
  obtain ⟨x, b, s, hx, rfl⟩ := repr z
  obtain ⟨y, c, t, hy, rfl⟩ := repr w
  exact ⟨x, y, b, c, s, t, hx, hy, rfl, rfl, fun hs ht' ↦
    (ht ⟨(height_ray _ _ _).trans hs, (height_ray _ _ _).trans ht'⟩).elim⟩

private theorem t2_part {S : Set Point}
    (sep : ∀ x y, Point.tip x ∈ S → Point.tip y ∈ S → x ≠ y →
      ∃ U V : Set Point, IsOpen U ∧ IsOpen V ∧ Point.tip x ∈ U ∧ Point.tip y ∈ V ∧
        ∀ p ∈ S, p ∈ U → p ∉ V) : T2Space S := by
  refine ⟨fun p q hne ↦ ?_⟩
  have pull {Y : Type} [TopologicalSpace Y] [T2Space Y] (f : Point → Y) (hf : Continuous f)
      (hn : f p ≠ f q) :
      ∃ U V : Set S, IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Disjoint U V := by
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation hn
    have hg := hf.comp (continuous_subtypeVal (p := (· ∈ S)))
    exact ⟨_, _, hu.preimage hg, hv.preimage hg, hp, hq, hd.preimage _⟩
  by_cases eh : height p.val = height q.val
  swap
  · exact pull _ continuous_height eh
  by_cases ev : ∀ i, coord i p.val = coord i q.val
  swap
  · obtain ⟨i, hi⟩ := not_forall.mp ev
    exact pull _ (continuous_coord i) hi
  rcases p with ⟨a | x, hp⟩ <;> rcases q with ⟨b | y, hq⟩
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

private noncomputable def stem (x : Label) (b : Word) (s : I) : Set Point :=
  ray x b '' Icc 0 s

private theorem tip_stem {x y b s} (h : Point.tip y ∈ stem x b s) : y = x ∧ s = 1 := by
  obtain ⟨t, ht, he⟩ := h
  have ht' : t = 1 := (height_ray _ _ _).symm.trans (congrArg height he)
  subst t
  exact ⟨Point.tip.inj (he.symm.trans (ray_end x b)), le_antisymm le_top ht.2⟩

private theorem joined_stem {x b} (hb : Permits x b) (s : I) :
    JoinedIn (stem x b s) (ray x b 0) (ray x b s) := by
  let f : I → Point := fun t ↦ ray x b (t * s)
  have hf : Continuous f := (continuous_ray hb).comp (continuous_id.mul continuous_const)
  refine ⟨⟨⟨f, hf⟩, by simp [f], by simp [f]⟩, fun t ↦ ⟨t * s, ⟨bot_le, ?_⟩, rfl⟩⟩
  change t.val * s.val ≤ s.val
  exact mul_le_of_le_one_left s.property.1 t.property.2

private theorem arcs : ArcConnectedSpace Point := by
  refine ⟨fun z w hne ↦ ?_⟩
  obtain ⟨x, y, b, c, s, t, hb, hc, rfl, rfl, hst⟩ := pair z w hne
  let S := stem x b s ∪ stem y c t
  have hD (p : Point) (hp : p ∈ S) (h : p ∈ avoids c) : p ∉ avoids b := by
    rcases hp with ⟨r, _, rfl⟩ | ⟨r, _, rfl⟩
    · exact not_avoids hb _
    · exact (not_avoids hc _ h).elim
  have : T2Space S := by
    apply t2_part
    intro u v hu hv hne'
    rcases hu with hu | hu <;> rcases hv with hv | hv
    · exact (hne' ((tip_stem hu).1.trans (tip_stem hv).1.symm)).elim
    · obtain ⟨rfl, hs⟩ := tip_stem hu
      obtain ⟨rfl, ht⟩ := tip_stem hv
      exact ⟨_, _, open_avoids c, open_avoids b, (hst hs ht).1, (hst hs ht).2, hD⟩
    · obtain ⟨rfl, ht⟩ := tip_stem hu
      obtain ⟨rfl, hs⟩ := tip_stem hv
      exact ⟨_, _, open_avoids b, open_avoids c, (hst hs ht).2, (hst hs ht).1,
        fun p hp hv hu ↦ hD p hp hu hv⟩
    exact (hne' ((tip_stem hu).1.trans (tip_stem hv).1.symm)).elim
  have hz : JoinedIn S (ray x b s) (ray x b 0) := (joined_stem hb s).symm.mono subset_union_left
  have hw : JoinedIn S (ray y c 0) (ray y c t) := (joined_stem hc t).mono subset_union_right
  rw [ray_root x y b c] at hz
  obtain ⟨p⟩ := (hz.trans hw).joined_subtype
  obtain ⟨q, hq, _⟩ := PathLoopErasure.path_contains_injective p
    (fun he ↦ hne (congrArg Subtype.val he))
  exact ⟨q.map continuous_subtypeVal,
    IsEmbedding.subtypeVal.comp (q.continuous.isClosedEmbedding hq).isEmbedding⟩

/-! ## The rational levels below the endpoints -/

private theorem level_countable (r : ℝ) :
    {p : Point | (height p).val = r ∧ r < 1}.Countable := by
  by_cases hr : r < 1
  swap
  · simp [hr]
  obtain ⟨n, hn⟩ := exists_nat_gt (r / (1 - r))
  have he {p : Node} (hp : p.t.val = r) (b : Word) (i : ℕ) (hi : n ≤ i) :
      branch b p.t i = 0 := by
    have h : r ≤ (i : ℝ) * (1 - r) :=
      ((div_lt_iff₀ (sub_pos.mpr hr)).mp
        (hn.trans_le (Nat.cast_le.mpr hi))).le
    simp [branch, hp, max_eq_left (sub_nonpos.mpr h)]
  let A := {p : Point | (height p).val = r ∧ r < 1}
  have repr' (p : A) : ∃ q : Node, p.val = .node q := by
    obtain ⟨q | x, hp⟩ := p
    · exact ⟨q, rfl⟩
    · exact (hr.ne (show r = 1 from hp.1.symm)).elim
  choose q hq using repr'
  choose b hb using fun p ↦ (q p).repr
  have hheight (p : A) : (q p).t.val = r := by
    have h := p.property.1
    rw [hq] at h
    exact h
  let code (p : A) : Fin n → Bool := fun i ↦ b p i
  have hi : Function.Injective code := by
    intro p p' e
    have ht : (q p).t = (q p').t := Subtype.ext ((hheight p).trans (hheight p').symm)
    have hv : (q p).v = (q p').v := by
      rw [hb, hb]
      funext i
      by_cases hil : i < n
      · have eq : b p i = b p' i := congrFun e ⟨i, hil⟩
        simp only [branch, ht, eq]
      · have h' := not_lt.mp hil
        rw [he (hheight p) _ _ h', he (hheight p') _ _ h']
    apply Subtype.ext
    rw [hq, hq]
    apply congrArg Point.node
    generalize q p = a, q p' = b at ht hv ⊢
    cases a
    cases b
    cases ht
    cases hv
    rfl
  have : Finite A := Finite.of_injective code hi
  exact countable_coe_iff.mp inferInstance

private theorem dispersion : HasCountableDispersionSet Point := by
  let D := ⋃ q : ℚ, {p : Point | (height p).val = q ∧ (q : ℝ) < 1}
  refine ⟨D, countable_iUnion fun _ ↦ level_countable _, ?_⟩
  intro W hw hc
  have hle {x y : Point} (hx : x ∈ W) (hy : y ∈ W) :
      (height x).val ≤ (height y).val := by
    by_contra! h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    obtain ⟨p, hp, hp'⟩ := hc.intermediate_value hy hx
      (continuous_subtypeVal.comp continuous_height).continuousOn (show (q : ℝ) ∈ _ from
        ⟨hq.le, hq'.le⟩)
    exact hw hp (mem_iUnion.mpr ⟨q, hp', hq'.trans_le (height x).property.2⟩)
  intro x hx y hy
  have hh {p : Point} (hp : p ∈ W) : height p = height x :=
    Subtype.ext (le_antisymm (hle hp hx) (hle hx hp))
  by_cases ht : height x = 1
  · have hsub : W ⊆ Point.tip '' univ := by
      rintro (p | z) hp
      · exact (p.lt.ne ((hh hp).trans ht)).elim
      exact ⟨z, mem_univ _, rfl⟩
    exact (tip_embedding.isEmbedding.isTotallyDisconnected_image.mpr
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)) _ hsub hc hx hy
  have hwc : W.Countable := by
    apply (level_countable (height x).val).mono
    intro p hp
    exact ⟨congrArg Subtype.val (hh hp), unitInterval.lt_one_iff_ne_one.mpr ht⟩
  have hcoord (n : ℕ) : coord n x = coord n y :=
    (hwc.image (coord n)).isTotallyDisconnected _ Subset.rfl
      (hc.image _ (continuous_coord n).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have he := hh hy
  cases x with
  | tip x => exact (ht rfl).elim
  | node p =>
    cases y with
    | tip y => exact (ht he.symm).elim
    | node q =>
      obtain ⟨t, h, v, _⟩ := p
      obtain ⟨t', _, v', _⟩ := q
      change t' = t at he
      subst t'
      have hva : v = v' := funext fun n ↦
        mul_left_cancel₀ (sub_ne_zero.mpr (fun e ↦ h.ne (Subtype.ext e.symm))) (hcoord n)
      subst v'
      rfl


/-! ## Two subspaces of the set of endpoints -/

private theorem beta : ContainsBetaNat Point := by
  classical
  let f (p : Ultrafilter ℕ) (w : Word) := decide ({n | w n = true} ∈ p)
  have hf : Continuous f := by
    refine continuous_pi fun w ↦ (continuous_bool_rng true).mpr ?_
    have he : (fun p ↦ f p w) ⁻¹' {true} = {p : Ultrafilter ℕ | {n | w n = true} ∈ p} := by
      ext p
      simp [f]
    rw [he]
    exact ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩
  have hi : Function.Injective f := by
    intro p q e
    ext A
    have he := congrFun e (fun n ↦ decide (n ∈ A))
    simpa [f] using he
  let c : Code := ⟨fun _ ↦ false⟩
  exact ⟨_, tip_embedding.isEmbedding.comp
    ((isEmbedding_prodMkLeft c).comp (hf.isClosedEmbedding hi).isEmbedding)⟩

private theorem code_size : #Code = 2 ^ 𝔠 := by
  let e : Code ≃ Cube := ⟨Code.bits, Code.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e]
  unfold Cube Word
  simp only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0]

private noncomputable def copyCode (c : Code) : Point := .tip (fun _ ↦ false, c)

private theorem copy_embedding : IsClosedEmbedding copyCode := by
  let d : Cube := fun _ ↦ false
  have h : IsClosedEmbedding (Prod.mk d : Code → Label) := by
    refine ⟨isEmbedding_prodMkRight d, ?_⟩
    have he : range (Prod.mk d : Code → Label) = Prod.fst ⁻¹' {d} := by
      ext ⟨x, y⟩
      simp [eq_comm]
    rw [he]
    exact isClosed_singleton.preimage continuous_fst
  exact tip_embedding.comp h

private theorem not_lindelof : ¬ LindelofSpace Point := by
  intro h
  have : LindelofSpace Code := copy_embedding.LindelofSpace
  have : Countable Code := countable_of_Lindelof_of_discrete
  have hm := (mk_le_aleph0 (α := Code)).trans aleph0_lt_continuum.le
  rw [code_size] at hm
  exact (cantor _).not_ge hm

private theorem high_weight : ¬ WeightAtMostContinuum Point := by
  rintro ⟨B, hb, hc⟩
  have choose (c : Code) : ∃ U : B, copyCode c ∈ U.val ∧
      ∀ d, copyCode d ∈ U.val → d = c := by
    obtain ⟨V, ho, he⟩ := copy_embedding.isEmbedding.isInducing.isOpen_iff.mp
      (isOpen_discrete ({c} : Set Code))
    have h : c ∈ copyCode ⁻¹' V := by rw [he]; exact rfl
    obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open h ho
    exact ⟨⟨U, hu⟩, hx, fun d hd ↦
      show d ∈ ({c} : Set Code) by rw [← he]; exact hs hd⟩
  choose g hg hu using choose
  have hi : Function.Injective g := by
    intro a b e
    exact hu b a (by rw [← e]; exact hg a)
  have hm := (mk_le_of_injective hi).trans hc
  rw [code_size] at hm
  exact (cantor _).not_ge hm

/-- The same arc-connected space with a countable dispersion set contains
a copy of βℕ and a closed discrete subspace of cardinality two to the continuum. -/
public theorem witness : ∃ (X : Type) (_ : TopologicalSpace X),
    ArcConnectedSpace X ∧ HasCountableDispersionSet X ∧ ContainsBetaNat X ∧
    ¬ LindelofSpace X ∧ ¬ WeightAtMostContinuum X ∧
    ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = 2 ^ 𝔠 ∧
      ∃ f : Y → X, IsClosedEmbedding f :=
  ⟨Point, inferInstance, arcs, dispersion, beta, not_lindelof, high_weight,
    Code, inferInstance, inferInstance, code_size, _, copy_embedding⟩

assert_standard_axioms witness

end TopologyByExample.BranchEndpoints
