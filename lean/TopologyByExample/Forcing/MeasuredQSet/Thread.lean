/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Fuse
public import TopologyByExample.Forcing.MeasuredQSet.GoodArith
public import TopologyByExample.Forcing.PointKept.Fix
import TopologyByExample.Forcing.RandomGuess.Merge
import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# The limit of a sequence of good steps

A sequence of stages is given which arises by good steps in a submodel `N`. The nodes which are kept
form a tree. We show that this tree is a condition: the exponents of the sets of labels tend to
infinity since each step increases them, the functions with an index in `N` are treated by the
steps, and the other ones avoid the slalom which contains the fixed points. The condition is generic
for `N`, and it forces that no test with a name in `N` is bad from some place on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept Filter
open RandomGuess hiding Table Le

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N δ : ZFSet.{u}} {l : ℕ → ℕ}

/-- The big sets of labels and their fixed points satisfy the requirements. -/
theorem fixes_fixedPts (hf : ∀ i, D.sys.fix i ≤ patt i) (T : ZFSet.{u}) :
    Run.Fixes (BigIn D T) (fixedPts D T) where
  lt i O v hv := by
    obtain ⟨-, α, hα, hp, -⟩ := hv
    exact zfNat_injective ((pair_mem_x hα).mp hp) ▸ pt_lt hα i
  card i O hO := (encard_fixedPts_le hO).trans (Nat.cast_le.mpr (hf i))

/-- The tree of the nodes which are kept. -/
noncomputable def limitTree (D : Params M) (T : ZFSet.{u}) (y : ℕ → Bool) (w : List ℕ)
    (σ : ℕ → Stage) : ZFSet.{u} := tset (Fusion.Limit (BigIn D T) y w σ)

/-- A sequence of stages which arises by good steps, for the point `y`, the slalom `W` and the
countable ordinal `δ`. -/
structure Thread (h : Setting D V T Y H θ N l) (δ : ZFSet.{u}) (y : ℕ → Bool) (W : ℕ → Set ℕ)
    (a K : ℕ → ZFSet.{u}) (e : ℕ → ℕ) (w : List ℕ) (σ : ℕ → Stage)
    (G : ℕ → List ℕ → ℕ → Test → Prop) : Prop where
  data : RowData (D.poset h.sub h.T_mem h.Y_mem) (aleph1In M) N a K e
  cover : ∀ α ∈ δ, ∃ n₀, ∀ n ≥ n₀, α ∈ a n
  rows : ∀ G ∈ N, ∀ e, IsRow (D.poset h.sub h.T_mem h.Y_mem) e G → ∃ n, K n = G
  avoid : ∀ α ∈ aleph1In M, α ∉ δ → ∀ᶠ j in atTop, D.pt α j ∉ W j
  thins : D.sys.Thins
  fix : ∀ i, D.sys.fix i ≤ patt i
  fusion : ∃ κ E, Fusion (BigIn D T) (fixedPts D T) y W w σ G κ E
  good : ∀ n, GoodStep D V T Y a K n ((σ n).lv (σ (n + 1)).l) (σ n).S (σ (n + 1)).S (G n)
  late : ∀ n, (σ n).lv₀ ≤ (σ (n + 1)).l
  mem : ∀ n, tset (σ n).S ∈ N
  limit : limitTree D T y w σ ∈ V

namespace Thread

variable {h : Setting D V T Y H θ N l} {y : ℕ → Bool} {W : ℕ → Set ℕ} {a K : ℕ → ZFSet.{u}}
  {e : ℕ → ℕ} {w : List ℕ} {σ : ℕ → Stage} {G : ℕ → List ℕ → ℕ → Test → Prop} {n : ℕ}
  {u : List ℕ} {q : ZFSet.{u}}

/-- Extensions of nodes correspond to extensions of lists. -/
theorem snoc_node (u : List ℕ) (d : ℕ) : snoc (node.{u} u) (zfNat d) = node (app u d) :=
  (node_concat u d).symm

/-- The labels of a node in the tree of a stage. -/
theorem nums_lab {κ E : ℕ} {τ : Stage} (hO : τ.Ok κ E) (hu : τ.S u) :
    nums (lab (tset.{u} τ.S) (node u)) = (lbls τ.S u : Set ℕ) := by
  ext d
  rw [mem_nums_lab, snoc_node, node_mem_tset, Finset.mem_coe, hO.mem_succs hu]

/-- **The labels in the tree of a stage.** From the first level on the exponents of the sets of
labels are large, and all labels are right for the indices under consideration. -/
theorem level (t : Thread h δ y W a K e w σ G) (hu : (σ (n + 2)).S u)
    (hl : (σ (n + 2)).l ≤ u.length) (hT : zfNat u.length ∈ T) :
    D.BigAt u.length n (lbls (σ (n + 2)).S u : Set ℕ) ∧ ∀ d ∈ lbls (σ (n + 2)).S u,
      ∀ α, α ∈ a n → α ∈ a (n + 1) → D.Right Y α u.length d := by
  obtain ⟨κ, E, hF⟩ := t.fusion
  have h1 := t.good n
  have h2 := t.good (n + 1)
  have hT' : zfNat (lh (node.{u} u)) ∈ T := by rwa [lh_node]
  rcases le_total ((σ (n + 1)).lv (σ (n + 2)).l) u.length with h3 | h3
  · have h4 := h2.step.big _ (node_mem_tset.mpr hu) (by rwa [lh_node]) hT'
    have h5 := h2.step.right _ (node_mem_tset.mpr hu) (by rwa [lh_node]) hT'
    rw [nums_lab (hF.ok _) hu, lh_node] at h4 h5
    exact ⟨h4.mono (Nat.le_succ n), fun d hd α _ hα ↦ h5 d hd α hα⟩
  · have hS := hF.sub (Nat.le_succ (n + 1)) hu
    have h4 : (σ n).lv (σ (n + 1)).l ≤ u.length := by
      have h5 := t.late (n + 1)
      rw [show (σ (n + 1)).lv₀ = (σ n).lv (σ (n + 1)).l by rw [hF.step n]; rfl] at h5
      exact h5.trans hl
    rcases h3.lt_or_eq with h3 | h3
    · have he : lbls (σ (n + 2)).S u = lbls (σ (n + 1)).S u := by
        refine lbls_congr fun d ↦ ⟨fun h ↦ hF.sub (Nat.le_succ (n + 1)) h, fun h ↦ ?_⟩
        obtain ⟨E', hE⟩ := hF.extends_ (n + 1)
        exact hE.low h (by rw [length_app]; exact h3)
      have h5 := h1.step.big _ (node_mem_tset.mpr hS) (by rwa [lh_node]) hT'
      have h6 := h1.step.right _ (node_mem_tset.mpr hS) (by rwa [lh_node]) hT'
      rw [nums_lab (hF.ok _) hS, lh_node] at h5 h6
      rw [he]
      exact ⟨h5, fun d hd α hα _ ↦ h6 d hd α hα⟩
    · have h4 := h2.step.big _ (node_mem_tset.mpr hu) (by rw [lh_node, h3]) hT'
      have h5 := h2.step.right _ (node_mem_tset.mpr hu) (by rw [lh_node, h3]) hT'
      rw [nums_lab (hF.ok _) hu, lh_node] at h4 h5
      exact ⟨h4.mono (Nat.le_succ n), fun d hd α _ hα ↦ h5 d hd α hα⟩

/-- Initial segments of nodes of the limit belong to the limit. -/
theorem limit_prefix (t : Thread h δ y W a K e w σ G) {v : List ℕ}
    (hu : Fusion.Limit (BigIn D T) y w σ u) (hv : v <+: u) :
    Fusion.Limit (BigIn D T) y w σ v := by
  obtain ⟨κ, E, hF⟩ := t.fusion
  obtain ⟨r, rfl⟩ := hv
  induction r using List.reverseRecOn with
  | nil => simpa using hu
  | append_singleton r d ih => exact ih (hF.limit_down (d := d) (by simpa [app] using hu))

/-- The labels of the limit at the levels of late stages. -/
theorem labels_limit (t : Thread h δ y W a K e w σ G) (hu : Fusion.Limit (BigIn D T) y w σ u)
    (n : ℕ) (hl : (σ (n + 3)).l ≤ u.length) (hT : zfNat u.length ∈ T) :
    ∃ A : Finset ℕ, A.Nonempty ∧ (∀ d, d ∈ A ↔ Fusion.Limit (BigIn D T) y w σ (app u d)) ∧
      D.BigAt u.length n (A : Set ℕ) ∧ fixedPts D T u.length A ⊆ W u.length ∧
        ∀ α, (∀ m ≥ n, α ∈ a m) → ∀ d ∈ A, D.Right Y α u.length d := by
  obtain ⟨κ, E, hF⟩ := t.fusion
  have hB := thins_bigIn t.thins T
  have hFx := fixes_fixedPts t.fix T
  obtain ⟨k, h1, h2⟩ := hF.exists_stage ((hF.strictMono.monotone (Nat.zero_le (n + 3))).trans hl)
  have hk : n + 3 ≤ k := by
    have h3 := hF.strictMono.lt_iff_lt.mp (hl.trans_lt h2)
    omega
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 2 := ⟨k - 2, by omega⟩
  obtain ⟨A, hA, hAi, hAb, hAF⟩ := hF.limit_labels hFx hB h1 h2 hu
  have hS := hF.limit_sub hu (m + 2)
  obtain ⟨h3, h4⟩ := t.level hS h1 hT
  have h5 : D.BigAt u.length (m - 1) (A : Set ℕ) :=
    hAb (m - 1) (fun _ ↦ h3.mono (by omega)) hT
  refine ⟨A, hA, hAi, h5.mono (by omega), hAF fun _ ↦ h5.mono (Nat.zero_le _), fun α hα d hd ↦
    h4 d (((hF.ok _).mem_succs hS).mpr (hF.limit_sub ((hAi d).mp hd) _)) α (hα m (by omega))
      (hα (m + 1) (by omega))⟩

/-- **The limit is a tree of the poset.** -/
theorem isCond (t : Thread h δ y W a K e w σ G) : D.IsCond T Y (limitTree D T y w σ) := by
  obtain ⟨κ, E, hF⟩ := t.fusion
  have hB := thins_bigIn t.thins T
  have hFx := fixes_fixedPts t.fix T
  have hsub : limitTree D T y w σ ⊆ tset (σ 0).S := fun x hx ↦ by
    obtain ⟨u, rfl⟩ := exists_node (tset_sub _ hx)
    exact node_mem_tset.mpr (hF.limit_sub (node_mem_tset.mp hx) 0)
  have h0 := ((mem_conds_of_valid h.sub h.valid).mp (t.good 0).cond₀).2
  refine ⟨fun x hx ↦ h0.sub (hsub hx), node_nil ▸ node_mem_tset.mpr Fusion.limit_nil,
    fun x hx s hs hsx ↦ ?_, fun x hx ↦ ?_, fun n ↦ ⟨(σ (n + 3)).l, fun x hx hl hT ↦ ?_⟩,
    fun α hα ↦ ?_⟩
  · obtain ⟨u, rfl⟩ := exists_node (tset_sub _ hx)
    obtain ⟨v, rfl⟩ := exists_node hs
    exact node_mem_tset.mpr (t.limit_prefix (node_mem_tset.mp hx) (node_subset_iff.mp hsx))
  · obtain ⟨u, rfl⟩ := exists_node (tset_sub _ hx)
    obtain ⟨d, hd⟩ := hF.limit_next hFx hB (node_mem_tset.mp hx)
    exact ⟨d, snoc_node u d ▸ node_mem_tset.mpr hd⟩
  · obtain ⟨u, rfl⟩ := exists_node (tset_sub _ hx)
    rw [lh_node] at hl hT ⊢
    obtain ⟨A, -, hAi, hAb, -⟩ := t.labels_limit (node_mem_tset.mp hx) n hl hT
    refine Eq.mp (congrArg (D.BigAt u.length n) (Set.ext fun d ↦ ?_)) hAb
    rw [mem_nums_lab, snoc_node, limitTree, node_mem_tset, Finset.mem_coe, hAi]
  · have key : ∃ k n, ∀ u : List ℕ, k ≤ u.length → (∀ m ≥ n, α ∈ a m) ∨ D.pt α u.length ∉
        W u.length := by
      by_cases hαδ : α ∈ δ
      · obtain ⟨n, hn⟩ := t.cover α hαδ
        exact ⟨0, n, fun u _ ↦ .inl hn⟩
      · obtain ⟨k, hk⟩ := eventually_atTop.mp (t.avoid α hα hαδ)
        exact ⟨k, 0, fun u hu ↦ .inr (hk _ hu)⟩
    obtain ⟨k, n, hk⟩ := key
    refine ⟨max k (σ (n + 3)).l, fun x hx hl hT ↦ ?_⟩
    obtain ⟨u, rfl⟩ := exists_node (tset_sub _ hx)
    rw [lh_node] at hl hT ⊢
    obtain ⟨A, ⟨d, hd⟩, hAi, -, hAF, hAr⟩ := t.labels_limit (node_mem_tset.mp hx) n
      ((le_max_right _ _).trans hl) hT
    have hmem {d : ℕ} (hd : d ∈ A) : snoc (node.{u} u) (zfNat d) ∈ limitTree D T y w σ :=
      snoc_node u d ▸ node_mem_tset.mpr ((hAi d).mp hd)
    rcases hk u ((le_max_left _ _).trans hl) with h1 | h1
    · exact ⟨d, hmem hd, hAr α h1 d hd⟩
    · obtain ⟨d, hd, hr⟩ := exists_right_of_not_fixes (Y := Y) (D := D) (l := α)
        (j := u.length) (O := (A : Set ℕ)) fun hfx ↦
          h1 (hAF ⟨hT, α, hα, (pair_mem_x hα).mpr rfl, hfx⟩)
      exact ⟨d, hmem hd, hr⟩

/-- The limit is a condition. -/
theorem mem_conds (t : Thread h δ y W a K e w σ G) : limitTree D T y w σ ∈ D.conds V T Y :=
  (mem_conds_of_valid h.sub h.valid).mpr ⟨t.limit, t.isCond⟩

/-- The limit is contained in the trees of all stages. -/
theorem sub (t : Thread h δ y W a K e w σ G) (n : ℕ) : limitTree D T y w σ ⊆ tset (σ n).S :=
  fun x hx ↦ by
    obtain ⟨κ, E, hF⟩ := t.fusion
    obtain ⟨u, rfl⟩ := exists_node (tset_sub _ hx)
    exact node_mem_tset.mpr (hF.limit_sub (node_mem_tset.mp hx) n)

/-- The tree of a stage is a condition. -/
theorem stage_mem (t : Thread h δ y W a K e w σ G) (n : ℕ) : tset (σ n).S ∈ D.conds V T Y := by
  cases n with
  | zero => exact (t.good 0).cond₀
  | succ n => exact (t.good n).cond

/-- **The limit is generic for the submodel.** -/
theorem generic (t : Thread h δ y W a K e w σ G) :
    IsNGenericIn V (D.poset h.sub h.T_mem h.Y_mem) N (limitTree D T y w σ) := by
  have hN := h.model.model
  have hPN : (D.poset h.sub h.T_mem h.Y_mem).P ∈ N := h.env.C
  refine ⟨t.mem_conds, fun d hdN hds hdd r hr ↦ ?_⟩
  obtain ⟨n, hn⟩ := t.rows _ (denseRow_mem h.model hPN (le_mem_model h) hdN) 0
    (isRow_denseRow hdd)
  obtain ⟨m, hm⟩ := (t.good n).dec 0
  obtain ⟨hrC, -, hrq⟩ := (poset_le h.sub h.T_mem h.Y_mem).mp hr
  obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid h.sub h.valid).mp hrC
  obtain ⟨v, hvr, -, hvl⟩ := hrc.tree.exists_above hrc.ne (n := m)
    (by rw [lh_empty]; exact Nat.zero_le _)
  have hrS : r ⊆ tset (σ (n + 1)).S := fun _ h ↦ t.sub _ (hrq h)
  have hSN := t.mem (n + 1)
  have hvS := hrS hvr
  obtain ⟨o, -, ho⟩ := hm v hvS hvl
  rw [hn] at ho
  obtain ⟨⟨a, ha, hva⟩, -⟩ := mem_denseRow.mp ho
  have hva := ((poset_le h.sub h.T_mem h.Y_mem).mp hva).2.2
  -- The member of the dense set can be found in the submodel.
  have hSc : IsCountableIn V (tset (σ (n + 1)).S) := isCountableIn_of_subset (hN.trans hSN)
    (finSeqs_mem_of_mem omega_mem) (tset_sub _) isCountableIn_finSeqs_omega
  have hvN : v ∈ N := hN.countable_subset hSN hSc hvS
  have hne := h.model.nonempty
  obtain ⟨a, haN, ha⟩ := hN.pick (sep_mem_model hN hdN (R := fun a ↦ ∀ x ∈ tset (σ (n + 1)).S,
    ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x) → x ∈ a) (by bdef hne))
    ⟨a, ZFSet.mem_sep.mpr ⟨ha, fun x hx h1 ↦ hva (mem_cone.mpr ⟨hx, h1.imp
      (fun h _ h' ↦ h _ h') fun h _ h' ↦ h _ h'⟩)⟩⟩
  obtain ⟨ha, hSa⟩ := ZFSet.mem_sep.mp ha
  have hcC := cone_mem_conds h.sub h.valid hrC hvr
  refine ⟨a, ZFSet.mem_inter.mpr ⟨ha, haN⟩, cone r v, hcC,
    (poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hcC, hrC, cone_sub⟩,
    (poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hcC, hds ha, fun x hx ↦ ?_⟩⟩
  obtain ⟨hx, hxv⟩ := mem_cone.mp hx
  exact hSa x (hrS hx) (hxv.imp (fun h _ h' ↦ h h') fun h _ h' ↦ h h')

/-- **No condition below the limit decides a bad test** for a name in the submodel, from some place
on. -/
theorem not_bad_row (t : Thread h δ y W a K e w σ G) {R : ZFSet.{u}} (hR : R ∈ N) {e' : ℕ}
    (hRr : IsRow (D.poset h.sub h.T_mem h.Y_mem) e' R) : ∃ k : ℕ, ∀ m ≥ k, ∀ p,
      (D.poset h.sub h.T_mem h.Y_mem).Le p (limitTree D T y w σ) → ∀ s : Test,
        ZFSet.pair p (ZFSet.pair (zfNat m) (zfNat (encode s))) ∈ R → ¬ Bad y W s := by
  obtain ⟨κ, E, hF⟩ := t.fusion
  obtain ⟨n, rfl⟩ := t.rows R hR e' hRr
  refine ⟨bd (σ (n + 1)).l, fun m hm p hp s hs ↦ ?_⟩
  obtain ⟨k, hk⟩ := (t.good n).dec m
  obtain ⟨hpC, -, hpq⟩ := (poset_le h.sub h.T_mem h.Y_mem).mp hp
  have hpc := ((mem_conds_of_valid h.sub h.valid).mp hpC).2
  obtain ⟨v, hvp, -, hvl⟩ := hpc.tree.exists_above hpc.ne (n := k)
    (by rw [lh_empty]; exact Nat.zero_le _)
  obtain ⟨u, rfl⟩ := exists_node (tset_sub _ (hpq hvp))
  rw [lh_node] at hvl
  have huS := t.sub (n + 1) (hpq hvp)
  obtain ⟨s', hs'⟩ := hk.exists_test hRr h.valid (t.good n).cond huS hvl.ge
  have hSc := ((mem_conds_of_valid h.sub h.valid).mp (t.stage_mem (n + 1))).2
  have hcp := cone_mem_conds h.sub h.valid hpC hvp
  have h1 := hRr.down ((poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hcp,
    cone_mem_conds h.sub h.valid (t.stage_mem (n + 1)) huS, fun x hx ↦ mem_cone.mpr
      ⟨t.sub _ (hpq (mem_cone.mp hx).1), (mem_cone.mp hx).2⟩⟩) hs'.2
  have h2 := hRr.down ((poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hcp, hpC, cone_sub⟩) hs
  obtain rfl := encode_injective (zfNat_injective (hRr.unique h1 h2))
  exact hF.not_bad_row (fixes_fixedPts t.fix T) (thins_bigIn t.thins T)
    (node_mem_tset.mp (hpq hvp)) hm (((t.good n).iff _ _ _).mpr hs')

end Thread

end TopologyByExample.Forcing.MeasuredQSet
