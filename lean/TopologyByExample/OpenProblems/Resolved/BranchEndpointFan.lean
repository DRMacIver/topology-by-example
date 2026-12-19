/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import all TopologyByExample.Theorems.BranchEndpoints
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Tactic.Linarith

/-!
# A locally arc-connected space with a countable dispersion set containing βℕ

Share the ultrafilter endpoints among countably many copies of the open
binary tree. Every neighbourhood of an endpoint contains the nodes of
all sufficiently late trees. On earlier trees use upward-closed patches.
Eventually zero rays are common to all endpoints, so any node in such a
patch can reach any of its endpoints. Between different endpoints we use
two rays from a late tree, each forbidden at the opposite endpoint.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.BranchEndpoints.Fan

private abbrev End := Ultrafilter ℕ

private inductive Space
  | tree : ℕ → Node → Space
  | endpt : End → Space

private def test (b : Word) : Set ℕ := {i | b (2 * i) = true}

private def Allowed (x : End) (b : Word) : Prop :=
  test b ∈ x ∨ ∃ n : ℕ, ∀ i ≥ n, b i = false

private theorem open_forbidden (b : Word) : IsOpen {x : End | ¬ Allowed x b} := by
  by_cases h : ∃ n : ℕ, ∀ i ≥ n, b i = false
  · simp [Allowed, h]
  simp only [Allowed, or_iff_not_imp_left, h, imp_false, not_not]
  exact (ultrafilter_isClosed_basic _).isOpen_compl

private noncomputable def mark (A : Set ℕ) (i : ℕ) : Bool := by
  classical
  exact if i % 2 = 0 then decide (i / 2 ∈ A) else true

private theorem allowed_mark {x : End} {A : Set ℕ} : Allowed x (mark A) ↔ A ∈ x := by
  classical
  have he : test (mark A) = A := by
    ext n
    simp [test, mark]
  rw [Allowed, he]
  refine ⟨fun h ↦ h.resolve_right ?_, Or.inl⟩
  · rintro ⟨n, hn⟩
    have := hn (2 * n + 1) (by omega)
    simp [mark] at this

private noncomputable def path (k : ℕ) (x : End) (b : Word) (t : I) : Space :=
  if h : t = 1 then .endpt x
  else .tree k ⟨t, unitInterval.lt_one_iff_ne_one.mpr h, branch b t, b, rfl⟩

@[simp] private theorem finish (k : ℕ) (x : End) (b : Word) : path k x b 1 = .endpt x := by
  simp [path]

private theorem common (k : ℕ) (x y : End) (b c : Word) : path k x b 0 = path k y c 0 := by
  have he : branch b 0 = branch c 0 := by funext n; simp [branch]
  simp [path, he]

private def Tests (U : Set Space) : Prop :=
  IsOpen (Space.endpt ⁻¹' U) ∧ ∀ k x b, Allowed x b → IsOpen (path k x b ⁻¹' U)

private structure Patch (U : Set Space) : Prop where
  tests : Tests U
  late : ∃ n : ℕ, ∀ k ≥ n, ∀ p, Space.tree k p ∈ U
  up : ∀ k x b (s t : I), s ≤ t → t < 1 → path k x b s ∈ U → path k x b t ∈ U

private theorem Patch.inter {U V : Set Space} (h : Patch U) (g : Patch V) : Patch (U ∩ V) := by
  obtain ⟨n, hn⟩ := h.late
  obtain ⟨m, hm⟩ := g.late
  exact ⟨⟨h.tests.1.inter g.tests.1, fun k x b ha ↦
    (h.tests.2 k x b ha).inter (g.tests.2 k x b ha)⟩,
    ⟨max n m, fun k hk p ↦ ⟨hn k ((le_max_left _ _).trans hk) p,
      hm k ((le_max_right _ _).trans hk) p⟩⟩,
    fun k x b s t hs ht he ↦ ⟨h.up k x b s t hs ht he.1, g.up k x b s t hs ht he.2⟩⟩

private instance : TopologicalSpace Space where
  IsOpen U := Tests U ∧ ∀ x, Space.endpt x ∈ U → ∃ V, Patch V ∧ Space.endpt x ∈ V ∧ V ⊆ U
  isOpen_univ := by
    have h : Tests univ := ⟨isOpen_univ, fun _ _ _ _ ↦ isOpen_univ⟩
    exact ⟨h, fun x _ ↦ ⟨_, ⟨h, ⟨0, fun _ _ _ ↦ trivial⟩, fun _ _ _ _ _ _ _ _ ↦ trivial⟩,
      trivial, Subset.rfl⟩⟩
  isOpen_inter U V h g := by
    refine ⟨⟨h.1.1.inter g.1.1, fun k x b ha ↦ (h.1.2 k x b ha).inter (g.1.2 k x b ha)⟩, ?_⟩
    intro x hx
    obtain ⟨A, ha, hxA, hA⟩ := h.2 x hx.1
    obtain ⟨B, hb, hxB, hB⟩ := g.2 x hx.2
    exact ⟨_, ha.inter hb, ⟨hxA, hxB⟩, inter_subset_inter hA hB⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_⟩
    · rw [sUnion_eq_iUnion]
      exact ⟨by rw [preimage_iUnion]; exact isOpen_iUnion fun s ↦ (h _ s.property).1.1,
        fun k x b ha ↦ by
          rw [preimage_iUnion]
          exact isOpen_iUnion fun s ↦ (h _ s.property).1.2 k x b ha⟩
    rintro x ⟨U, hu, hx⟩
    obtain ⟨V, hv, hxv, hs⟩ := (h U hu).2 _ hx
    exact ⟨_, hv, hxv, hs.trans (subset_sUnion_of_mem hu)⟩

private theorem Patch.open {U : Set Space} (h : Patch U) : IsOpen U :=
  ⟨h.tests, fun _ hx ↦ ⟨U, h, hx, Subset.rfl⟩⟩

private theorem continuous_path (k : ℕ) {x : End} {b : Word} (h : Allowed x b) :
    Continuous (path k x b) := continuous_def.mpr fun _ hu ↦ hu.1.2 k x b h

private noncomputable def level (k : ℕ) : Space → I
  | .endpt _ => 1
  | .tree j p => if j = k then p.t else 1

private theorem level_path (j k : ℕ) (x : End) (b : Word) (t : I) :
    level k (path j x b t) = if j = k then t else 1 := by
  by_cases ht : t = 1 <;> simp [path, ht, level]

private theorem continuous_level (k : ℕ) : Continuous (level k) := by
  have htest {V : Set I} (hv : IsOpen V) : Tests (level k ⁻¹' V) := by
    refine ⟨hv.preimage (continuous_const (y := (1 : I))), fun j x b _ ↦ ?_⟩
    rw [preimage_preimage]
    simp only [level_path]
    by_cases h : j = k
    · simpa [h] using hv
    simp only [h, ↓reduceIte]
    exact hv.preimage continuous_const
  refine continuous_def.mpr fun U hu ↦ ⟨htest hu, ?_⟩
  intro x hx
  have h : (1 : I) ∈ U := hx
  obtain ⟨t, ht, hs⟩ := exists_Ioc_subset_of_mem_nhds (hu.mem_nhds h) ⟨0, zero_lt_one⟩
  refine ⟨level k ⁻¹' Ioi t, ⟨htest isOpen_Ioi, ⟨k + 1, ?_⟩, ?_⟩, ht,
    fun p hp ↦ hs ⟨hp, le_top⟩⟩
  · intro j hj p
    simpa [level, show j ≠ k by omega] using ht
  intro j y b r s hrs _ hr
  simp only [mem_preimage, mem_Ioi, level_path] at hr ⊢
  by_cases he : j = k
  · simp only [he, ↓reduceIte] at hr ⊢
    exact lt_of_lt_of_le hr hrs
  simp [he, ht]

private theorem end_embedding : IsEmbedding Space.endpt := by
  refine (IsClosedEmbedding.of_continuous_injective_isClosedMap
    (show Continuous Space.endpt from continuous_def.mpr fun _ h ↦ h.1.1)
    (fun _ _ ↦ Space.endpt.inj) ?_).isEmbedding
  intro S hs
  have h : Patch (Space.endpt '' S)ᶜ := by
    refine ⟨⟨?_, ?_⟩, ⟨0, fun _ _ _ ↦ by simp⟩, ?_⟩
    · have hi : Function.Injective Space.endpt := fun _ _ ↦ Space.endpt.inj
      rw [preimage_compl, preimage_image_eq _ hi]
      exact hs.isOpen_compl
    · intro k x b _
      rw [preimage_compl, isOpen_compl_iff]
      apply Set.Finite.isClosed
      apply (finite_singleton (1 : I)).subset
      rintro t ⟨y, _, he⟩
      by_contra hn
      simp [path, show t ≠ 1 from hn] at he
    intro _ _ _ _ t _ ht _
    simp [path, ht.ne]
  exact isOpen_compl_iff.mp h.open

private theorem along (p : Node) (x : End) (k : ℕ) :
    ∃ b, Allowed x b ∧ path k x b p.t = .tree k p := by
  obtain ⟨t, ht, v, b, rfl⟩ := p
  have hl := unitInterval.coe_lt_one.mpr ht
  obtain ⟨n, hn⟩ := exists_nat_gt (t.val / (1 - t.val))
  let c : Word := fun i ↦ if i < n then b i else false
  have he : branch c t = branch b t := by
    funext i
    by_cases h : i < n
    · simp [branch, c, h]
    have hm : t.val ≤ (i : ℝ) * (1 - t.val) :=
      ((div_lt_iff₀ (sub_pos.mpr hl)).mp (hn.trans_le (Nat.cast_le.mpr (le_of_not_gt h)))).le
    simp [branch, c, h, max_eq_left (sub_nonpos.mpr hm)]
  exact ⟨c, Or.inr ⟨n, fun i hi ↦ ite_eq_right (not_lt.mpr hi)⟩, by simp [path, ht.ne, he]⟩

private theorem rises {s t : I} (hst : s ≤ t) (b c : Word) (hne : branch b s ≠ branch c s) :
    branch b t ≠ branch c t := by
  intro he
  apply hne
  funext n
  have h0 : s.val - (n : ℝ) * (1 - s.val) ≤ t.val - (n : ℝ) * (1 - t.val) := by
    apply sub_le_sub (show s.val ≤ t.val from hst)
    exact mul_le_mul_of_nonneg_left
      (sub_le_sub_left (show s.val ≤ t.val from hst) _) (Nat.cast_nonneg _)
  have hz := max_le_max_left (0 : ℝ) h0
  have h := congrFun he n
  have hp := le_max_left (0 : ℝ) (s.val - (n : ℝ) * (1 - s.val))
  cases hb : b n <;> cases hc : c n <;> simp only [branch, hb, hc, Bool.false_eq_true,
    ↓reduceIte] at h ⊢ <;> linarith

private def avoid (k : ℕ) (b : Word) : Set Space :=
  {z | match z with
    | .endpt x => ¬ Allowed x b
    | .tree j p => j ≠ k ∨ p.v ≠ branch b p.t}

private theorem open_avoid (k : ℕ) (b : Word) : IsOpen (avoid k b) := by
  apply Patch.open
  refine ⟨⟨open_forbidden _, ?_⟩, ⟨k + 1, fun j hj _ ↦ Or.inl (by omega)⟩, ?_⟩
  · intro j x c hc
    have ho : IsOpen {t | j ≠ k ∨ branch c t ≠ branch b t} := by
      by_cases h : j = k
      · simp only [h, ne_eq, not_true_eq_false, false_or]
        exact isOpen_ne_fun (continuous_pi (continuous_branch c))
           (continuous_pi (continuous_branch b))
      simp [h]
    by_cases hb : Allowed x b
    · have e : path j x c ⁻¹' avoid k b =
          {t | j ≠ k ∨ branch c t ≠ branch b t} ∩ {1}ᶜ := by
        ext t
        by_cases ht : t = 1 <;> simp [ht, path, avoid, hb]
      rw [e]
      exact ho.inter isOpen_compl_singleton
    have e : path j x c ⁻¹' avoid k b = {t | j ≠ k ∨ branch c t ≠ branch b t} := by
      ext t
      by_cases ht : t = 1
      · have hne : branch c 1 ≠ branch b 1 := fun e ↦ hb (branch_one e ▸ hc)
        simp [ht, avoid, hb, hne]
      simp [ht, path, avoid]
    rwa [e]
  intro j x c s t h ht hs
  simp only [path, dite_eq_right ht.ne, dite_eq_right (lt_of_le_of_lt h ht).ne,
    avoid, mem_ofPred_eq] at hs ⊢
  exact hs.imp_right (rises h _ _)

private theorem not_avoid {x b} (h : Allowed x b) (k : ℕ) (t : I) :
    path k x b t ∉ avoid k b := by
  by_cases ht : t = 1 <;> simp [ht, path, avoid, h]

private theorem t2 {S : Set Space}
    (sep : ∀ x y, Space.endpt x ∈ S → Space.endpt y ∈ S → x ≠ y →
      ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ Space.endpt x ∈ U ∧ Space.endpt y ∈ V ∧
        ∀ p ∈ S, p ∈ U → p ∉ V) : T2Space S := by
  refine ⟨fun p q hne ↦ ?_⟩
  by_cases e : ∀ k, level k p = level k q
  swap
  · obtain ⟨k, hk⟩ := not_forall.mp e
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation hk
    have hg := (continuous_level k).comp (continuous_subtypeVal (p := (· ∈ S)))
    exact ⟨_, _, hu.preimage hg, hv.preimage hg, hp, hq, hd.preimage _⟩
  rcases p with ⟨⟨k, a⟩ | x, hp⟩ <;> rcases q with ⟨⟨j, b⟩ | y, hq⟩
  · have h := e k
    by_cases he : j = k
    swap
    · simp [level, he, a.lt.ne] at h
    subst j
    have ht : a.t = b.t := by simpa [level] using h
    have hv : a.v ≠ b.v := by
      intro hv
      cases a; cases b; cases ht; cases hv
      exact hne rfl
    let P (V : Set (ℕ → ℝ)) := {z : Space | match z with
      | .tree _ p => p.v ∈ V
      | _ => False}
    have ho (V) (hV : IsOpen V) : IsOpen (P V) := by
      refine ⟨⟨by simp [P], ?_⟩, fun _ h ↦ False.elim h⟩
      intro i u c _
      have h : path i u c ⁻¹' P V = branch c ⁻¹' V ∩ {1}ᶜ := by
        ext t
        by_cases h : t = 1 <;> simp [path, h, P]
      rw [h]
      exact (hV.preimage (continuous_pi (continuous_branch c))).inter isOpen_compl_singleton
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hv
    refine ⟨_, _, (ho U hu).preimage continuous_subtypeVal,
      (ho V hv).preimage continuous_subtypeVal, hx, hy, disjoint_left.mpr ?_⟩
    rintro ⟨⟨_, _⟩ | _, _⟩ h h'
    · exact disjoint_left.mp hd h h'
    exact h
  · have := e k
    simp [level, a.lt.ne] at this
  · have := e j
    simp [level, Ne.symm b.lt.ne] at this
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    sep x y hp hq (fun e ↦ hne (Subtype.ext (congrArg Space.endpt e)))
  exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hx, hy,
    disjoint_left.mpr fun z hz ↦ hd z z.property hz⟩

private theorem obtain_arc {U : Set Space} {x y : U} (hne : x ≠ y)
    {S : Set Space} (hs : S ⊆ U) [T2Space S] (h : JoinedIn S x.val y.val) :
    ∃ p : Path x y, IsEmbedding p := by
  obtain ⟨p⟩ := h.joined_subtype
  obtain ⟨q, hq, _⟩ := PathLoopErasure.path_contains_injective p
    (fun h ↦ hne (Subtype.ext (congrArg (Subtype.val : S → Space) h)))
  let e : S → U := inclusion hs
  have he : IsEmbedding e := IsEmbedding.subtypeVal.of_comp_iff.mp IsEmbedding.subtypeVal
  exact ⟨q.map he.continuous, he.comp (q.continuous.isClosedEmbedding hq).isEmbedding⟩

private def part (V : Set Space) (x : End) := {z ∈ V | ∀ y, z = .endpt y → y = x}

private theorem join_tip {V : Set Space} (hv : Patch V) {x : End} (hx : Space.endpt x ∈ V)
    {p : Space} (hp : p ∈ part V x) : JoinedIn (part V x) p (.endpt x) := by
  have he : Space.endpt x ∈ part V x := ⟨hx, fun _ e ↦ (Space.endpt.inj e).symm⟩
  cases p with
  | endpt y =>
    rw [hp.2 y rfl]
    exact JoinedIn.refl he
  | tree k p =>
    obtain ⟨b, hb, h⟩ := along p x k
    let f (s : I) := path k x b (max s p.t)
    have hf : Continuous f := (continuous_path k hb).comp (continuous_id.max continuous_const)
    have h0 : f 0 = .tree k p := by
      unfold f
      have he : max (0 : I) p.t = p.t := max_eq_right bot_le
      rw [he, h]
    have h1 : max (1 : I) p.t = (1 : I) := max_eq_left le_top
    refine ⟨⟨⟨f, hf⟩, h0, by simp [f, h1]⟩, fun t ↦ ?_⟩
    by_cases ht : max t p.t = 1
    · change path k x b (max t p.t) ∈ part V x
      rwa [ht, finish]
    have hs : path k x b p.t ∈ V := by rw [h]; exact hp.1
    refine ⟨hv.up k x b _ _ (le_max_right _ _) (unitInterval.lt_one_iff_ne_one.mpr ht) hs, ?_⟩
    simp [f, path, ht]

private theorem mixed {V : Set Space} (hv : Patch V) {p q : V} (hne : p ≠ q)
    (x : End) (hx : Space.endpt x ∈ V) (hp : p.val ∈ part V x)
    (hq : q.val ∈ part V x) : ∃ r : Path p q, IsEmbedding r := by
  have : T2Space (part V x) := t2 fun i j hi hj hij ↦
    (hij ((hi.2 i rfl).trans (hj.2 j rfl).symm)).elim
  exact obtain_arc hne (S := part V x) (fun _ h ↦ h.1)
    ((join_tip hv hx hp).trans (join_tip hv hx hq).symm)

private theorem arc_patch {V : Set Space} (hv : Patch V) {z : End} (hz : Space.endpt z ∈ V) :
    ArcConnectedSpace V := by
  refine ⟨fun p q hne ↦ ?_⟩
  rcases p with ⟨⟨i, a⟩ | x, hp⟩ <;> rcases q with ⟨⟨j, d⟩ | y, hq⟩
  · exact mixed hv hne z hz ⟨hp, by simp⟩ ⟨hq, by simp⟩
  · exact mixed hv hne y hq ⟨hp, by simp⟩ ⟨hq, by simp⟩
  · exact mixed hv hne x hp ⟨hp, by simp⟩ ⟨hq, by simp⟩
  have hx : x ≠ y := fun e ↦ hne (Subtype.ext (congrArg Space.endpt e))
  have pick : ∃ A : Set ℕ, A ∈ x ∧ A ∉ y := by
    by_contra! h
    exact hx (Ultrafilter.eq_of_le (show (y : Filter ℕ) ≤ x from fun _ hs ↦ h _ hs)).symm
  obtain ⟨A, hxA, hyA⟩ := pick
  let b := mark A
  let c := mark Aᶜ
  have hb : Allowed x b := allowed_mark.mpr hxA
  have hc : Allowed y c := allowed_mark.mpr (Ultrafilter.compl_mem_iff_notMem.mpr hyA)
  have hbc : ¬ Allowed x c := fun h ↦ (Ultrafilter.compl_mem_iff_notMem.mp
    (allowed_mark.mp h)) hxA
  have hcb : ¬ Allowed y b := fun h ↦ hyA (allowed_mark.mp h)
  obtain ⟨k, hk⟩ := hv.late
  let S := range (path k x b) ∪ range (path k y c)
  have dr (p : Space) (h : p ∈ S) (ha : p ∈ avoid k c) : p ∉ avoid k b := by
    rcases h with ⟨t, rfl⟩ | ⟨t, rfl⟩
    · exact not_avoid hb k _
    · exact (not_avoid hc k t ha).elim
  have ends {u : End} (h : Space.endpt u ∈ S) : u = x ∨ u = y := by
    rcases h with ⟨t, h⟩ | ⟨t, h⟩ <;> by_cases ht : t = 1 <;> simp [path, ht] at h
    · exact Or.inl h.symm
    · exact Or.inr h.symm
  have : T2Space S := by
    refine t2 fun u v hu hw huv ↦ ?_
    rcases ends hu with rfl | rfl <;> rcases ends hw with rfl | rfl
    · exact (huv rfl).elim
    · exact ⟨_, _, open_avoid k c, open_avoid k b, hbc, hcb, dr⟩
    · exact ⟨_, _, open_avoid k b, open_avoid k c, hcb, hbc, fun p h u v ↦ dr p h v u⟩
    exact (huv rfl).elim
  have hs : S ⊆ V := by
    rintro _ (⟨t, rfl⟩ | ⟨t, rfl⟩) <;> by_cases ht : t = 1
    · rwa [ht, finish]
    · simp only [path, dite_eq_right ht]; exact hk k le_rfl _
    · rwa [ht, finish]
    · simp only [path, dite_eq_right ht]; exact hk k le_rfl _
  have hx' : JoinedIn S (path k x b 0) (.endpt x) :=
    ⟨⟨⟨_, continuous_path k hb⟩, rfl, finish _ _ _⟩, fun t ↦ Or.inl ⟨t, rfl⟩⟩
  have hy' : JoinedIn S (path k y c 0) (.endpt y) :=
    ⟨⟨⟨_, continuous_path k hc⟩, rfl, finish _ _ _⟩, fun t ↦ Or.inr ⟨t, rfl⟩⟩
  rw [common k x y b c] at hx'
  exact obtain_arc hne hs (hx'.symm.trans hy')

private theorem local_arcs : LocallyArcConnectedSpace Space := by
  refine ⟨fun z U hu hz ↦ ?_⟩
  cases z with
  | endpt x =>
    obtain ⟨V, hv, hx, hs⟩ := hu.2 x hz
    exact ⟨V, hv.open, hx, hs, arc_patch hv hx⟩
  | tree k p =>
    let V := U ∩ level k ⁻¹' Iio 1
    have hv : IsOpen V := hu.inter (isOpen_Iio.preimage (continuous_level k))
    have hp : Space.tree k p ∈ V := ⟨hz, by simpa [level] using p.lt⟩
    let W := pathComponentIn V (.tree k p)
    have no (x : End) (h : Space.endpt x ∈ W) : False :=
      lt_irrefl (1 : I) (pathComponentIn_subset h).2
    have hw : IsOpen W := by
      refine ⟨⟨?_, ?_⟩, fun x h ↦ (no x h).elim⟩
      · rw [show Space.endpt ⁻¹' W = ∅ from eq_empty_of_forall_notMem no]
        exact isOpen_empty
      intro j u b hb
      have hf := continuous_path j hb
      let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
      refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
      have hm : path j u b t ∈ V := pathComponentIn_subset (show path j u b t ∈ W from ht)
      refine Filter.mem_of_superset
        (pathComponentIn_mem_nhds ((hv.preimage hf).mem_nhds (x := t) hm)) ?_
      intro s hs
      exact JoinedIn.trans ht ((JoinedIn.map hs hf.continuousOn).mono (image_preimage_subset _ _))
    have : T2Space W := t2 fun x _ h ↦ (no x h).elim
    have : PathConnectedSpace W := isPathConnected_iff_pathConnectedSpace.mp
      (isPathConnected_pathComponentIn hp)
    exact ⟨W, hw, mem_pathComponentIn_self hp, pathComponentIn_subset.trans inter_subset_left,
      arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
        injectivelyPathConnectedSpace_of_t2_pathPreconnected⟩


private def raw : Space → ℕ → ℝ
  | .tree _ p => p.v
  | .endpt _ => 0

private theorem raw_continuous {k} : ContinuousOn raw (level k ⁻¹' Iio 1) := by
  rw [continuousOn_open_iff (isOpen_Iio.preimage (continuous_level k))]
  intro V hv
  have no (x : End) (h : Space.endpt x ∈ level k ⁻¹' Iio (1 : I) ∩ raw ⁻¹' V) : False :=
    lt_irrefl (1 : I) h.1
  refine ⟨⟨?_, ?_⟩, fun x h ↦ (no x h).elim⟩
  · rw [show Space.endpt ⁻¹' (level k ⁻¹' Iio 1 ∩ raw ⁻¹' V) = ∅ from eq_empty_of_forall_notMem no]
    exact isOpen_empty
  intro j u b hb
  have he : path j u b ⁻¹' (level k ⁻¹' Iio 1 ∩ raw ⁻¹' V) =
      path j u b ⁻¹' (level k ⁻¹' Iio 1) ∩ branch b ⁻¹' V := by
    ext t
    by_cases h : t = 1 <;> simp [path, h, raw, level]
  rw [he]
  exact ((isOpen_Iio.preimage (continuous_level k)).preimage (continuous_path _ hb)).inter
    (hv.preimage (continuous_pi (continuous_branch b)))

private theorem count_level (k : ℕ) (r : ℝ) :
    {p : Space | (level k p).val = r ∧ r < 1}.Countable := by
  let f : Space → Point
    | .tree _ p => .node p
    | .endpt _ => .tip (fun _ ↦ false, ⟨fun _ ↦ false⟩)
  have node {z : Space} (h : (level k z).val = r ∧ r < 1) : ∃ p, z = .tree k p := by
    cases z with
    | endpt _ => exact (h.2.ne h.1.symm).elim
    | tree j p =>
      by_cases he : j = k
      · exact ⟨p, by rw [he]⟩
      exact (h.2.ne (by simpa [level, he] using h.1.symm)).elim
  apply MapsTo.countable_of_injOn (f := f) _ _ (level_countable r)
  · intro z hz
    obtain ⟨p, rfl⟩ := node hz
    exact ⟨by simpa [level, f, height] using hz.1, hz.2⟩
  intro z hz w hw he
  obtain ⟨p, rfl⟩ := node hz
  obtain ⟨q, rfl⟩ := node hw
  exact congrArg (Space.tree k) (Point.node.inj he)

private theorem disp : HasCountableDispersionSet Space := by
  let D := ⋃ k : ℕ, ⋃ q : ℚ, {p : Space | (level k p).val = q ∧ (q : ℝ) < 1}
  refine ⟨D, countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ count_level _ _, ?_⟩
  intro W hw hc
  have le (k : ℕ) {x y : Space} (hx : x ∈ W) (hy : y ∈ W) :
      (level k x).val ≤ (level k y).val := by
    by_contra! h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    obtain ⟨p, hp, hp'⟩ := hc.intermediate_value hy hx
      (continuous_subtypeVal.comp (continuous_level k)).continuousOn
      (show (q : ℝ) ∈ _ from ⟨hq.le, hq'.le⟩)
    exact hw hp (mem_iUnion.mpr ⟨k, mem_iUnion.mpr
      ⟨q, hp', hq'.trans_le (level k x).property.2⟩⟩)
  by_cases hend : W ⊆ Space.endpt '' univ
  · exact (end_embedding.isTotallyDisconnected_image.mpr
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)) W hend hc
  obtain ⟨z, hz, hn⟩ := not_subset.mp hend
  cases z with
  | endpt x => exact (hn ⟨x, mem_univ _, rfl⟩).elim
  | tree k p =>
    have eh {y : Space} (hy : y ∈ W) : level k y = p.t :=
      (Subtype.ext (le_antisymm (le k hy hz) (le k hz hy)) : level k y = level k (.tree k p)).trans
        (by simp [level])
    have hsub : W ⊆ level k ⁻¹' Iio 1 := fun y hy ↦ (eh hy).trans_lt p.lt
    have hct : W.Countable := by
      apply (count_level k p.t.val).mono
      intro y hy
      exact ⟨congrArg Subtype.val (eh hy), unitInterval.coe_lt_one.mpr p.lt⟩
    have node {y : Space} (hy : y ∈ W) : ∃ q, y = .tree k q ∧ q.t = p.t := by
      have h := eh hy
      cases y with
      | endpt x => exact (p.lt.ne h.symm).elim
      | tree j q =>
        by_cases e : j = k
        · subst j
          exact ⟨q, rfl, by simpa [level] using h⟩
        simp [level, e, p.lt.ne.symm] at h
    intro x hx y hy
    have hv : raw x = raw y :=
      (hct.image raw).isTotallyDisconnected _ Subset.rfl
        (hc.image _ (raw_continuous.mono hsub)) (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    obtain ⟨a, rfl, ha⟩ := node hx
    obtain ⟨b, rfl, hb⟩ := node hy
    have ht := ha.trans hb.symm
    change a.v = b.v at hv
    cases a; cases b; cases ht; cases hv
    rfl

/-- TBE-OP-10429. -/
public theorem op10429 : OpenProblems.FrontierMined.Curated100Frontier10429 :=
  ⟨Space, inferInstance, ⟨_, end_embedding⟩, disp, local_arcs⟩

assert_standard_axioms op10429

end TopologyByExample.BranchEndpoints.Fan
