/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.FineMeasures

/-!
# A non-collectionwise-Hausdorff MCP space from a supercompact cardinal

We reflect a free countably complete ultrafilter through a fine measure. The resulting
family of ultrafilters gives a topology on a grid with its row and column ends. Countable
completeness gives monotone countable paracompactness, while the reflection property
obstructs disjoint neighbourhoods of all the ends.

Good and Knight (*Monotonically countably paracompact, collectionwise Hausdorff spaces and
measurable cardinals*, Proc. Amer. Math. Soc. 134 (2006), 591–597) obtain such a space from
two measurable cardinals, a weaker hypothesis. The fine measures are from `FineMeasures`,
which adapts `SupercompactMeasurable` by Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Filter Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.MCPGrid

open Forcing FineMeasures

variable {J R : Type}

section Reflection

variable {u : Ultrafilter J}

private theorem pick {A : Type} {P : J → A → Prop}
    (h : ∀ᶠ j in (u : Filter J), ∃ a, P j a) :
    ∃ f : J → A, ∀ᶠ j in (u : Filter J), P j (f j) := by
  obtain ⟨-, a, -⟩ := h.exists
  have : Nonempty A := ⟨a⟩
  exact ⟨fun j ↦ Classical.epsilon (P j), h.mono fun _ hj ↦ Classical.epsilon_spec hj⟩

private theorem varying {A : Type} {P : J → A → Prop}
    (h : ∀ f : J → A, ∀ᶠ j in (u : Filter J), P j (f j)) :
    ∀ᶠ j in (u : Filter J), ∀ a, P j a := by
  by_contra hn
  obtain ⟨f, hf⟩ := pick ((Ultrafilter.eventually_not.mpr hn).mono
    fun _ hj ↦ not_forall.mp hj)
  exact Ultrafilter.eventually_not.mp hf (h f)

private def reflects (s : J → Set (R ⊕ Set R)) (v : Ultrafilter R)
    (j : J) (C : Set R) : Prop :=
  ∃ B : Set R, Sum.inr B ∈ s j ∧ B ∈ v ∧ ∀ r ∈ B, Sum.inl r ∈ s j → r ∈ C

private theorem reflection {s : J → Set (R ⊕ Set R)}
    (hf : ∀ i, ∀ᶠ j in (u : Filter J), i ∈ s j)
    (hp : ∀ f : J → R ⊕ Set R, (∀ᶠ j in (u : Filter J), f j ∈ s j) →
      ∃ x, ∀ᶠ j in (u : Filter J), f j = x)
    (v : Ultrafilter R) (C : J → Set R) :
    (∀ᶠ j in (u : Filter J), reflects s v j (C j)) ↔
      {r | ∀ᶠ j in (u : Filter J), r ∈ C j} ∈ v := by
  constructor
  · intro h
    obtain ⟨B, hB⟩ := pick (P := fun j B ↦ Sum.inr B ∈ s j ∧ B ∈ v ∧
      ∀ r ∈ B, Sum.inl r ∈ s j → r ∈ C j) h
    obtain ⟨x, hx⟩ := hp (fun j ↦ Sum.inr (B j)) (hB.mono fun _ h ↦ h.1)
    obtain ⟨k, hk, rfl⟩ := (hB.and hx).exists
    refine mem_of_superset hk.2.1 ?_
    intro r hr
    change ∀ᶠ j in (u : Filter J), r ∈ C j
    filter_upwards [hB, hx, hf (Sum.inl r)] with j hj he hs
    exact hj.2.2 r ((Sum.inr.inj he).symm ▸ hr) hs
  · intro h
    let T := {r | ∀ᶠ j in (u : Filter J), r ∈ C j}
    have hgood : ∀ᶠ j in (u : Filter J), ∀ r, r ∈ T → Sum.inl r ∈ s j → r ∈ C j := by
      apply varying
      intro f
      rw [Ultrafilter.eventually_imp, Ultrafilter.eventually_imp]
      intro hT hs
      obtain ⟨x, hx⟩ := hp (fun j ↦ Sum.inl (f j)) hs
      obtain ⟨k, hk, rfl⟩ := (hT.and hx).exists
      filter_upwards [hx, show ∀ᶠ j in (u : Filter J), f k ∈ C j from hk] with j he hj
      exact (Sum.inl.inj he).symm ▸ hj
    filter_upwards [hgood, hf (Sum.inr T)] with j hj hT
    exact ⟨T, hT, h, hj⟩

private def good (v : Ultrafilter R) : Prop :=
  CountableInterFilter (v : Filter R) ∧ ∀ x : R, {x} ∉ v

private theorem reflected_ultrafilters [CountableInterFilter (u : Filter J)]
    {v : Ultrafilter R} (hv : good v) {V : J → Set R → Prop}
    (hmono : ∀ j A B, A ⊆ B → V j A → V j B)
    (h : ∀ C : J → Set R, (∀ᶠ j in (u : Filter J), V j (C j)) ↔
      {r | ∀ᶠ j in (u : Filter J), r ∈ C j} ∈ v) :
    ∀ᶠ j in (u : Filter J), ∃ w : Ultrafilter R, good w ∧ ∀ C, V j C ↔ C ∈ w := by
  have := hv.1
  have ht : ∀ᶠ j in (u : Filter J), V j univ :=
    (h fun _ ↦ univ).mpr (by
      simp only [mem_univ, eventually_true, ofPred_true]
      exact univ_mem)
  have hc : ∀ᶠ j in (u : Filter J), ∀ C, V j Cᶜ ↔ ¬ V j C := by
    apply varying
    intro C
    have he : {r | ∀ᶠ j in (u : Filter J), r ∈ (C j)ᶜ} =
        {r | ∀ᶠ j in (u : Filter J), r ∈ C j}ᶜ := by
      ext r
      exact Ultrafilter.eventually_not
    rw [show (∀ᶠ j in (u : Filter J), V j (C j)ᶜ ↔ ¬ V j (C j)) ↔
        (∀ᶠ j in (u : Filter J), V j (C j)ᶜ → ¬ V j (C j)) ∧
        (∀ᶠ j in (u : Filter J), ¬ V j (C j) → V j (C j)ᶜ) by
      simp only [iff_iff_implies_and_implies, eventually_and],
      Ultrafilter.eventually_imp, Ultrafilter.eventually_not, Ultrafilter.eventually_imp,
      Ultrafilter.eventually_not, h, h, he, Ultrafilter.compl_mem_iff_notMem]
    exact ⟨id, id⟩
  have hi : ∀ᶠ j in (u : Filter J), ∀ C : ℕ → Set R, (∀ n, V j (C n)) → V j (⋂ n, C n) := by
    apply varying
    intro C
    rw [Ultrafilter.eventually_imp, eventually_countable_forall, h]
    intro hC
    have he : {r | ∀ᶠ j in (u : Filter J), r ∈ ⋂ n, C j n} =
        ⋂ n, {r | ∀ᶠ j in (u : Filter J), r ∈ C j n} := by
      ext r
      simp only [mem_ofPred_eq, mem_iInter, eventually_countable_forall]
    rw [he, ← Ultrafilter.mem_coe, countable_iInter_mem]
    exact fun n ↦ (h (fun j ↦ C j n)).mp (hC n)
  have hs : ∀ᶠ j in (u : Filter J), ∀ x : R, ¬ V j {x} := by
    apply varying
    intro f
    rw [Ultrafilter.eventually_not, h]
    intro hf
    obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem hf
    apply hv.2 x
    refine mem_of_superset hf (fun y hy ↦ ?_)
    obtain ⟨j, he, he'⟩ := (Filter.Eventually.and hy hx).exists
    exact (show y = f j from he).trans (show x = f j from he').symm
  filter_upwards [ht, hc, hi, hs] with j hj hcompl hinter hfree
  let F : Filter R := {
    sets := {C | V j C}
    univ_sets := hj
    sets_of_superset := fun {A B} hA hAB ↦ hmono j A B hAB hA
    inter_sets := by
      intro A B hA hB
      let C (n : ℕ) : Set R := if n = 0 then A else B
      refine hmono j (⋂ n, C n) (A ∩ B) ?_ (hinter C ?_)
      · intro r hr
        exact ⟨by simpa [C] using mem_iInter.mp hr 0, by simpa [C] using mem_iInter.mp hr 1⟩
      · intro n
        unfold C
        split
        · exact hA
        · exact hB }
  have hF : CountableInterFilter F := by
    constructor
    intro S hS hmem
    rcases S.eq_empty_or_nonempty with rfl | hne
    · rw [sInter_empty]
      exact univ_mem
    obtain ⟨C, rfl⟩ := hS.exists_eq_range hne
    rw [sInter_range]
    exact hinter C fun n ↦ hmem _ (mem_range_self n)
  let w := Ultrafilter.ofComplNotMemIff F fun C ↦ (not_congr (hcompl C)).trans not_not
  exact ⟨w, ⟨hF, hfree⟩, fun _ ↦ Iff.rfl⟩


private theorem family [CountableInterFilter (u : Filter J)] {v : Ultrafilter R}
    (hv : good v) {s : J → Set (R ⊕ Set R)}
    (hs : ∀ j, #(s j) < #R)
    (hf : ∀ i, ∀ᶠ j in (u : Filter J), i ∈ s j)
    (hp : ∀ f : J → R ⊕ Set R, (∀ᶠ j in (u : Filter J), f j ∈ s j) →
      ∃ x, ∀ᶠ j in (u : Filter J), f j = x) :
    good u ∧ ∃ w : J → Ultrafilter R, (∀ j, good (w j)) ∧
      ∀ C : J → Set R, (∀ r, ∀ᶠ j in (u : Filter J), r ∈ C j) → ∃ j, C j ∈ w j := by
  refine ⟨⟨inferInstance, ?_⟩, ?_⟩
  · intro j hj
    have hall (r : R) : Sum.inl r ∈ s j := by
      have he : ∀ᶠ k in (u : Filter J), k = j := hj
      obtain ⟨k, rfl, hr⟩ := (he.and (hf (Sum.inl r))).exists
      exact hr
    exact (hs j).not_ge ⟨⟨fun r ↦ ⟨Sum.inl r, hall r⟩,
      fun _ _ he ↦ Sum.inl.inj (congrArg Subtype.val he)⟩⟩
  have hmono : ∀ j A B, A ⊆ B → reflects s v j A → reflects s v j B := by
    rintro j A B hAB ⟨D, hd, hvd, h⟩
    exact ⟨D, hd, hvd, fun r hr hs ↦ hAB (h r hr hs)⟩
  let P (j : J) (W : Ultrafilter R) := good W ∧ ∀ C, reflects s v j C ↔ C ∈ W
  have he : ∀ᶠ j in (u : Filter J), ∃ W, P j W :=
    reflected_ultrafilters hv hmono (reflection hf hp v)
  have exists_w (j : J) : ∃ W, good W ∧ ((∃ W', P j W') → P j W) := by
    by_cases h : ∃ W, P j W
    · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec⟩
    · exact ⟨v, hv, fun h' ↦ (h h').elim⟩
  choose w hw using exists_w
  refine ⟨w, fun j ↦ (hw j).1, fun C hC ↦ ?_⟩
  have hm := (reflection hf hp v C).mpr
    (mem_of_superset (univ_mem : Set.univ ∈ (v : Filter R)) (fun r _ ↦ hC r))
  obtain ⟨j, hj, hmj⟩ := (he.and hm).exists
  exact ⟨j, ((hw j).2 hj).2 _ |>.mp hmj⟩

end Reflection

section Grid

private inductive Point (R J : Type) where
  | row (r : R)
  | col (j : J)
  | cross (r : R) (j : J)

open Point

variable (u : Ultrafilter J) (w : J → Ultrafilter R)

private def measure : Point R J → Ultrafilter (R × J)
  | row r => u.map (fun j ↦ (r, j))
  | col j => (w j).map (fun r ↦ (r, j))
  | cross r j => pure (r, j)

private def trace (A : Set (Point R J)) : Set (R × J) := {p | cross p.1 p.2 ∈ A}

private abbrev space : TopologicalSpace (Point R J) where
  IsOpen A := ∀ x ∈ A, trace A ∈ measure u w x
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hA hB x hx := inter_mem (hA x hx.1) (hB x hx.2)
  isOpen_sUnion _ h x hx := by
    obtain ⟨A, hA, hx⟩ := hx
    exact mem_of_superset (h A hA x hx) fun _ hp ↦ mem_sUnion_of_mem hp hA

private theorem distinguish (hu : good u) (hw : ∀ j, good (w j)) :
    Function.Injective (measure u w) := by
  let A (r : R) := {p : R × J | p.1 = r}
  let B (j : J) := {p : R × J | p.2 = j}
  have ha (r : R) : A r ∈ measure u w (row r) :=
    show ∀ᶠ _ in (u : Filter J), r = r from Eventually.of_forall fun _ ↦ rfl
  have hb (j : J) : B j ∈ measure u w (col j) :=
    show ∀ᶠ _ in (w j : Filter R), j = j from Eventually.of_forall fun _ ↦ rfl
  have hrow (r : R) (x : Point R J) (h : measure u w (row r) = measure u w x) :
      row r = x := by
    have hr : A r ∈ measure u w x := h ▸ ha r
    cases x with
    | row s =>
      obtain ⟨_, hs⟩ := Ultrafilter.nonempty_of_mem (Ultrafilter.mem_map.mp hr)
      exact congrArg row (show s = r from hs).symm
    | col j => exact ((hw j).2 r hr).elim
    | cross s j =>
      exact (hu.2 j (show B j ∈ measure u w (row r) from h.symm ▸
        (show B j ∈ measure u w (cross s j) from rfl))).elim
  have hcol (j : J) (x : Point R J) (h : measure u w (col j) = measure u w x) :
      col j = x := by
    have hj : B j ∈ measure u w x := h ▸ hb j
    cases x with
    | row r => exact (hu.2 j hj).elim
    | col k =>
      obtain ⟨_, hk⟩ := Ultrafilter.nonempty_of_mem (Ultrafilter.mem_map.mp hj)
      exact congrArg col (show k = j from hk).symm
    | cross r k =>
      exact ((hw j).2 r (show A r ∈ measure u w (col j) from h.symm ▸
        (show A r ∈ measure u w (cross r k) from rfl))).elim
  rintro (r | j | ⟨r, j⟩) x h
  · exact hrow _ _ h
  · exact hcol _ _ h
  cases x with
  | row s => exact (hrow _ _ h.symm).symm
  | col k => exact (hcol _ _ h.symm).symm
  | cross s k =>
    have he : (r, j) = (s, k) := Ultrafilter.pure_injective h
    cases he
    rfl

private theorem hausdorff (hu : good u) (hw : ∀ j, good (w j)) :
    @T2Space _ (space u w) := by
  let _ := space u w
  let cut (A : Set (R × J)) := {x | A ∈ measure u w x}
  have ho (A : Set (R × J)) : IsOpen (cut A) := fun _ h ↦ h
  constructor
  intro x y hxy
  have hn : ¬ ∀ A ∈ measure u w x, A ∈ measure u w y :=
    fun h ↦ hxy ((distinguish u w hu hw (Ultrafilter.coe_le_coe.mp (fun _ ↦ h _))).symm)
  push Not at hn
  obtain ⟨A, hA, hB⟩ := hn
  refine ⟨cut A, cut Aᶜ, ho _, ho _, hA, Ultrafilter.compl_mem_iff_notMem.mpr hB, ?_⟩
  exact Set.disjoint_left.mpr fun _ h₁ h₂ ↦ Ultrafilter.compl_mem_iff_notMem.mp h₂ h₁

private def ends : Set (Point R J) :=
  {x | match x with
    | row _ | col _ => True
    | cross _ _ => False}

private theorem closure_test (A : Set (Point R J)) (x : Point R J) :
    x ∈ @closure _ (space u w) A → x ∈ A ∨ trace A ∈ measure u w x := by
  let _ := space u w
  intro hx
  by_contra! hn
  let V := {x} ∪ (endsᶜ ∩ Aᶜ)
  have ho : IsOpen V := by
    rintro y (rfl | ⟨hy, h⟩)
    · refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hn.2) ?_
      exact fun _ hp ↦ Or.inr ⟨id, hp⟩
    · cases y with
      | row _ | col _ => exact (hy trivial).elim
      | cross _ _ => exact Or.inr ⟨hy, h⟩
  obtain ⟨y, hy, hA⟩ := mem_closure_iff.mp hx V ho (Or.inl rfl)
  rcases hy with h | h
  · exact hn.1 ((show y = x from h) ▸ hA)
  · exact h.2 hA

private def expand (A : Set (Point R J)) : Set (Point R J) :=
  {x | match x with
    | row r => row r ∈ A
    | col j => col j ∈ A
    | cross r j => cross r j ∈ A ∨ row r ∈ A ∨ col j ∈ A}

private theorem expand_mono : Monotone (@expand R J) := by
  intro A B h x hx
  cases x with
  | row _ | col _ => exact h hx
  | cross _ _ => exact hx.imp (@h _) (Or.imp (@h _) (@h _))

private theorem expand_open (A : Set (Point R J)) :
    @IsOpen _ (space u w) (expand A) := by
  intro x hx
  cases x with
  | row r =>
    change ∀ᶠ j in (u : Filter J), cross r j ∈ expand A
    exact Eventually.of_forall fun _ ↦ Or.inr (Or.inl hx)
  | col j =>
    change ∀ᶠ r in (w j : Filter R), cross r j ∈ expand A
    exact Eventually.of_forall fun _ ↦ Or.inr (Or.inr hx)
  | cross _ _ => exact hx

private theorem mcp (hu : good u) (hw : ∀ j, good (w j)) :
    @IsMonotonicallyCountablyParacompact _ (space u w) := by
  let _ := space u w
  refine ⟨fun F n ↦ expand (F n), ?_,
    fun _ _ _ _ _ _ _ _ h n ↦ expand_mono (h n)⟩
  intro F _ hF hE
  have hmiss (x : Point R J) : ∃ n, x ∉ F n := by
    by_contra! h
    exact (notMem_empty x) (hE ▸ mem_iInter.mpr h)
  have he (x : Point R J) : ∃ n, x ∉ expand (F n) := by
    cases x with
    | row r => exact hmiss (row r)
    | col j => exact hmiss (col j)
    | cross r j =>
      obtain ⟨n, hn⟩ := hmiss (cross r j)
      obtain ⟨m, hm⟩ := hmiss (row r)
      obtain ⟨k, hk⟩ := hmiss (col j)
      refine ⟨max n (max m k), ?_⟩
      rintro (h | h | h)
      · exact hn (hF (le_max_left _ _) h)
      · exact hm (hF ((le_max_left _ _).trans (le_max_right _ _)) h)
      · exact hk (hF ((le_max_right _ _).trans (le_max_right _ _)) h)
  constructor
  · refine fun n ↦ ⟨expand_open u w _, ?_⟩
    intro x hx
    cases x with
    | row _ | col _ => exact hx
    | cross _ _ => exact Or.inl hx
  rw [Set.eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨n, hn⟩ := he x
  have hc : CountableInterFilter (measure u w x : Filter (R × J)) := by
    cases x with
    | row r =>
      have := hu.1
      rw [measure, Ultrafilter.coe_map]
      infer_instance
    | col j =>
      have := (hw j).1
      rw [measure, Ultrafilter.coe_map]
      infer_instance
    | cross r j =>
      rw [measure, Ultrafilter.coe_pure, ← principal_singleton]
      infer_instance
  have ht (m : ℕ) : trace (expand (F m)) ∈ measure u w x := by
    have hc := closure_test u w _ x (mem_iInter.mp hx (max n m))
    have hm := hc.resolve_left (fun h ↦ hn (expand_mono (hF (le_max_left _ _)) h))
    refine mem_of_superset hm (fun p hp ↦ ?_)
    change cross p.1 p.2 ∈ expand (F m)
    exact expand_mono (hF (le_max_right n m)) hp
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem
    (countable_iInter_mem (l := (measure u w x : Filter (R × J))).mpr ht)
  obtain ⟨k, hk⟩ := he (cross p.1 p.2)
  exact hk (mem_iInter.mp hp k)

private theorem not_cwh
    (h : ∀ C : J → Set R, (∀ r, ∀ᶠ j in (u : Filter J), r ∈ C j) → ∃ j, C j ∈ w j) :
    ¬ @IsCollectionwiseHausdorff _ (space u w) := by
  let _ := space u w
  intro hc
  have hclosed : IsClosed (ends : Set (Point R J)) := by
    constructor
    intro x hx
    cases x with
    | row _ | col _ => exact (hx trivial).elim
    | cross _ _ => exact hx
  have hd : IsDiscrete (ends : Set (Point R J)) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    refine ⟨endsᶜ ∪ {x}, ?_, ?_⟩
    · intro y _
      exact Eventually.of_forall fun _ ↦ Or.inl id
    · rw [union_inter_distrib_right, compl_inter_self, empty_union]
      exact inter_eq_left.mpr (singleton_subset_iff.mpr hx)
  obtain ⟨U, hU, hpair⟩ := hc ends hclosed hd
  let a (r : R) : (ends : Set (Point R J)) := ⟨row r, trivial⟩
  let b (j : J) : (ends : Set (Point R J)) := ⟨col j, trivial⟩
  let C (j : J) : Set R := {r | cross r j ∈ U (a r)}
  have hC (r : R) : ∀ᶠ j in (u : Filter J), r ∈ C j :=
    (hU (a r)).1 (row r) (hU (a r)).2
  obtain ⟨j, hj⟩ := h C hC
  have hb : ∀ᶠ r in (w j : Filter R), cross r j ∈ U (b j) :=
    (hU (b j)).1 (col j) (hU (b j)).2
  obtain ⟨r, hr, hr'⟩ := ((show ∀ᶠ r in (w j : Filter R), r ∈ C j from hj).and hb).exists
  have hne : a r ≠ b j := by
    intro he
    have hbad : (row r : Point R J) = col j := congrArg Subtype.val he
    cases hbad
  exact Set.disjoint_left.mp (hpair hne) hr hr'

end Grid

/-- TBE-OP-1709 holds relative to a supercompact cardinal. This concerns the existence of
the space alone, leaving the single-measurable implication in TBE-OP-11171 open. -/
public theorem op1709 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn Set.univ κ) :
    Opit2Ch57To70.GalwaySingleMeasurableCardinalNonCwhMcp := by
  obtain ⟨κ, hκ⟩ := h
  let c := max ℵ₀ κ.card
  obtain ⟨R, v, he, hv, huni⟩ :=
    successor hκ (le_max_left ℵ₀ κ.card) (le_max_right _ _)
  have hs : c < #R := (Order.lt_succ c).trans_eq he.symm
  have hgood : good v := by
    refine ⟨hv, fun r hr ↦ ?_⟩
    have hlt : 1 < #R := (one_lt_aleph0.trans_le (le_max_left _ _)).trans hs
    exact hlt.not_ge ((huni {r} hr).ge.trans (mk_set_eq_one_iff.mpr ⟨r, rfl⟩).le)
  obtain ⟨J, u, s, hu, hsmall, hf, hp⟩ := fine hκ (R ⊕ Set R)
  have hsize (j : J) : #(s j) < #R := ((hsmall j).trans (le_max_right _ _)).trans_lt hs
  obtain ⟨hgu, w, hw, h⟩ := family hgood hsize hf hp
  exact ⟨Point R J, space u w, hausdorff u w hgu hw, mcp u w hgu hw, not_cwh u w h⟩

end TopologyByExample.OpenProblems.Resolved.MCPGrid
