/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Escape

/-!
# A positive branch through a positive tree

Assume `𝔡 ≤ 𝔞` and let a good family of fewer than `𝔠` pairs be given. Every tree whose successor
sets are all positive has a branch with positive range. First the tree is thinned to a tree whose
successor sets are almost disjoint from every member and whose branches are strictly increasing.
Then a binary tree of Miller subtrees is built: at each node the tree is pruned by the escaping
lemma and split into two subtrees whose codes disagree. Along every binary sequence the subtrees
shrink to a single branch and their codes converge; the limit codes have no common extensions, so
one of them is extended by no code of the family. Along that sequence every member is handled at
some finite stage, and the branch escapes all handled members.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Ordinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-! ### Limits of chains of lists and of codes -/

theorem prefix_chain {t : ℕ → List ℕ} (hmono : ∀ n, t n <+: t (n + 1)) {m n : ℕ}
    (h : m ≤ n) : t m <+: t n := by
  induction n, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ n _ ih => exact ih.trans (hmono n)

/-- An increasing chain of lists of unbounded length converges to a sequence. -/
theorem exists_limit_of_prefix_chain {t : ℕ → List ℕ} (hmono : ∀ n, t n <+: t (n + 1))
    (hlen : ∀ n, n ≤ (t n).length) : ∃ f, ∀ n, pre f n <+: t n := by
  refine ⟨fun m => (t (m + 1)).getD m 0, fun n => ?_⟩
  have : pre (fun m => (t (m + 1)).getD m 0) n = (t n).take n := by
    refine List.ext_getElem (by simp [hlen n]) fun i h1 h2 => ?_
    have hi : i < n := by simpa using h1
    have hl : i < (t (i + 1)).length := by have := hlen (i + 1); omega
    simp only [pre, List.getElem_ofFn, List.getElem_take]
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hl, Option.getD_some]
    exact (prefix_chain hmono (Nat.succ_le_of_lt hi)).getElem hl
  rw [this]
  exact List.take_prefix _ _

/-- The limit of a chain of codes. -/
noncomputable def limCode (c : ℕ → Code) : Code :=
  (⨆ n, (c n).1, fun ζ => @decide (∃ n, ζ < (c n).1 ∧ (c n).2 ζ = true)
    (Classical.propDecidable _))

theorem codeLE_chain {c : ℕ → Code} (hc : ∀ n, CodeLE (c n) (c (n + 1))) {m n : ℕ}
    (h : m ≤ n) : CodeLE (c m) (c n) := by
  induction n, h using Nat.le_induction with
  | base => exact CodeLE.refl _
  | succ n _ ih => exact ih.trans (hc n)

theorem codeLE_limCode {c : ℕ → Code} (hc : ∀ n, CodeLE (c n) (c (n + 1)))
    (hb : BddAbove (range fun n => (c n).1)) (n : ℕ) : CodeLE (c n) (limCode c) := by
  refine ⟨le_ciSup hb n, fun ζ hζ => ?_⟩
  simp only [limCode]
  cases h : (c n).2 ζ
  · symm
    simp only [decide_eq_false_iff_not, not_exists, not_and]
    intro m hm hcm
    rcases le_total m n with hmn | hmn
    · have := (codeLE_chain hc hmn).2 ζ hm
      rw [hcm, h] at this
      exact Bool.noConfusion this
    · have := (codeLE_chain hc hmn).2 ζ hζ
      rw [hcm, h] at this
      exact Bool.noConfusion this
  · symm
    simpa using ⟨n, hζ, h⟩

theorem exists_lt_of_lt_limCode {c : ℕ → Code} (hb : BddAbove (range fun n => (c n).1))
    {ζ : Ordinal.{0}} (h : ζ < (limCode c).1) : ∃ n, ζ < (c n).1 :=
  (lt_ciSup_iff hb).1 h

/-- Among continuum many codes without common extensions, one is extended by no code of a small
family. -/
theorem exists_fresh_code {η : (ℕ → Bool) → Code}
    (hinc : ∀ g g', g ≠ g' → ∀ c, CodeLE (η g) c → CodeLE (η g') c → False)
    {G : Set (Set ℕ × Code)} (hsm : SmallFam G) : ∃ g, ∀ p ∈ G, ¬ CodeLE (η g) p.2 := by
  obtain ⟨ι, e, hι, hGe⟩ := hsm
  by_contra hcon
  push Not at hcon
  have hc : ∀ g, ∃ i, CodeLE (η g) (e i).2 := by
    intro g
    obtain ⟨p, hp, hle⟩ := hcon g
    obtain ⟨i, rfl⟩ := hGe hp
    exact ⟨i, hle⟩
  choose c hc using hc
  have hinj : Function.Injective c := by
    intro g g' h
    by_contra hne
    exact hinc g g' hne _ (hc g) (h ▸ hc g')
  have := Cardinal.mk_le_of_injective hinj
  rw [mk_nat_bool] at this
  exact absurd hι (not_lt.mpr this)

section Branch

variable {S : Ordinal.{0} → Set ℕ} {G : Set (Set ℕ × Code)}

/-- A positive tree contains a Miller tree whose successor sets are almost disjoint from every
member and whose branches are strictly increasing. -/
theorem exists_base_tree (hS : OmegaSplitting S)
    (hda : dominatingNumber ≤ almostDisjointNumber) (hG : GoodFam S G) (hsm : SmallFam G)
    {T : Set (List ℕ)} (hT : IsTree T) (hpos : ∀ s ∈ T, ¬ InIdeal (fam G) (succSet T s)) :
    ∃ p, IsMiller p ∧ p ⊆ T ∧ (∀ s, ∀ A ∈ fam G, (succSet p s ∩ A).Finite) ∧
      ∀ f, IsBranch p f → StrictMono f := by
  classical
  have hY : ∀ s, ∃ Y : Set ℕ, s ∈ T → Y ⊆ succSet T s ∧ Y.Infinite ∧
      ∀ x ∈ G, (Y ∩ x.1).Finite := by
    intro s
    by_cases hs : s ∈ T
    · obtain ⟨Y, η, hYX, hYi, hη, hbits, hYG⟩ := extend hS hda hG hsm (hpos s hs)
      exact ⟨Y, fun _ => ⟨hYX, hYi, fun x hx => (hYG x hx).1⟩⟩
    · exact ⟨∅, fun h => absurd h hs⟩
  choose Y hY using hY
  have hsplit : ∀ s ∈ T, s ∈ Split T := fun s hs => ⟨hs, infinite_of_not_inIdeal (hpos s hs)⟩
  let P : List ℕ → ℕ → Prop := fun s k => k ∈ Y s ∧ ∀ x ∈ s, x < k
  have hP : ∀ s ∈ Split T, {k | k ∈ succSet T s ∧ P s k}.Infinite := by
    intro s hs
    obtain ⟨hYs, hYi, -⟩ := hY s hs.1
    refine Set.Infinite.mono (fun k (hk : k ∈ Y s \ Iic s.sum) => ⟨hYs hk.1, hk.1,
      fun x hx => ?_⟩) (hYi.sdiff (finite_Iic s.sum))
    exact (List.le_sum_of_mem hx).trans_lt (not_le.mp hk.2)
  have hTM : IsMiller T := isMiller_of_forall_infinite hT fun s hs => (hsplit s hs).2
  refine ⟨prune T P, prune_isMiller hTM hP, prune_subset T P, ?_, ?_⟩
  · rintro s _ ⟨x, hx, rfl⟩
    by_cases hs : s ∈ T
    · refine ((hY s hs).2.2 x hx).subset fun k ⟨hk, hkx⟩ => ⟨?_, hkx⟩
      obtain ⟨-, -, h⟩ := (prune_append_iff hT).1 hk
      exact (h (hsplit s hs)).1
    · refine finite_empty.subset fun k ⟨hk, _⟩ => hs ?_
      exact hT.2 s k (prune_subset T P hk)
  · intro f hf
    obtain ⟨hfT, hfP⟩ := isBranch_prune_iff.1 hf
    exact strictMono_of_forall_lt fun n => (hfP n (hsplit _ (hfT n))).2

/-- **The positive branch.** Assume `𝔡 ≤ 𝔞`. Every tree whose successor sets are positive for a
good small family has a branch with positive range. -/
theorem exists_positive_branch (hS : OmegaSplitting S)
    (hda : dominatingNumber ≤ almostDisjointNumber) (hG : GoodFam S G) (hsm : SmallFam G)
    {T : Set (List ℕ)} (hT : IsTree T) (hpos : ∀ s ∈ T, ¬ InIdeal (fam G) (succSet T s)) :
    ∃ f, IsBranch T f ∧ ¬ InIdeal (fam G) (range f) := by
  classical
  obtain ⟨p, hpM, hpT, hpad, hpmono⟩ := exists_base_tree hS hda hG hsm hT hpos
  -- the escaping prunings
  have hesc : ∀ q : Set (List ℕ), ∃ Gb : List ℕ → ℕ, IsMiller q → q ⊆ p →
      ∀ f, IsBranch (prune q fun s k => Gb s ≤ k) f → StrictMono f →
        ∀ F : Finset (Set ℕ), (∀ A ∈ F, ∃ x ∈ G, x.1 = A ∧ Handled (treeCode S q) x.2) →
          (range f \ ⋃ A ∈ F, A).Infinite := by
    intro q
    by_cases h : IsMiller q ∧ q ⊆ p
    · obtain ⟨Gb, hGb⟩ := exists_escape hS hG hpad h.1 h.2
      exact ⟨Gb, fun _ _ => hGb⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose Gb hGb using hesc
  let R : Set (List ℕ) → Set (List ℕ) := fun q => prune q fun s k => Gb q s ≤ k
  let Inv : Set (List ℕ) × List ℕ → Prop := fun x =>
    IsMiller x.1 ∧ x.1 ⊆ p ∧ x.2 ∈ x.1 ∧ ∀ s ∈ x.1, s <+: x.2 ∨ x.2 <+: s
  -- one splitting step
  have hnext : ∀ (x : Set (List ℕ) × List ℕ) (n : ℕ), ∃ y : Bool → Set (List ℕ) × List ℕ,
      Inv x → ∀ b, Inv (y b) ∧ (y b).1 ⊆ R x.1 ∧ x.2 <+: (y b).2 ∧ n ≤ (y b).2.length ∧
        treeAlpha S (R x.1) < treeAlpha S (y b).1 ∧
        (treeCode S (y b).1).2 (treeAlpha S (R x.1)) = b := by
    intro x n
    by_cases hx : Inv x
    · obtain ⟨hxM, hxp, hxt, hxc⟩ := hx
      have hRM : IsMiller (R x.1) := prune_ge_isMiller hxM (Gb x.1)
      obtain ⟨r, hr⟩ := exists_split_children hS hRM
      have hb : ∀ b, ∃ yb : Set (List ℕ) × List ℕ, Inv yb ∧ yb.1 ⊆ R x.1 ∧ x.2 <+: yb.2 ∧
          n ≤ yb.2.length ∧ treeAlpha S (R x.1) < treeAlpha S yb.1 ∧
          (treeCode S yb.1).2 (treeAlpha S (R x.1)) = b := by
        intro b
        obtain ⟨hrM, hrR, hlt, hbit⟩ := hr b
        obtain ⟨f, hf, -⟩ := hrM.exists_branch hrM.tree.1
        set L := max n x.2.length
        have hL : (pre f L) ∈ r b := hf L
        have hLx : pre f L ∈ x.1 := prune_subset _ _ (hrR hL)
        have hpre : x.2 <+: pre f L := by
          rcases hxc _ hLx with h | h
          · have hlen : (pre f L).length = x.2.length :=
              le_antisymm h.length_le (by simp [L])
            rw [h.eq_of_length hlen]
          · exact h
        have hresM : IsMiller (restrict (r b) (pre f L)) := restrict_isMiller hrM hL
        have hcode := codeLE_treeCode hS hrM hresM (restrict_subset _ _)
        refine ⟨(restrict (r b) (pre f L), pre f L), ⟨hresM, ?_, ⟨hL, Or.inl
          (List.prefix_refl _)⟩, fun s hs => hs.2⟩, (restrict_subset _ _).trans hrR, hpre,
          by simp [L], hlt.trans_le hcode.1, ?_⟩
        · exact ((restrict_subset _ _).trans hrR).trans ((prune_subset _ _).trans hxp)
        · rw [← hcode.2 _ hlt]; exact hbit
      choose y hy using hb
      exact ⟨y, fun _ => hy⟩
    · exact ⟨fun _ => x, fun h => absurd h hx⟩
  choose nx hnx using hnext
  -- the binary tree of stages
  let D : (ℕ → Bool) → ℕ → Set (List ℕ) × List ℕ := fun g =>
    fun n => Nat.rec (p, []) (fun m x => nx x (m + 1) (g m)) n
  have hD0 : ∀ g, D g 0 = (p, []) := fun _ => rfl
  have hDs : ∀ g n, D g (n + 1) = nx (D g n) (n + 1) (g n) := fun _ _ => rfl
  have hinv : ∀ g n, Inv (D g n) := by
    intro g n
    induction n with
    | zero => exact ⟨hpM, subset_rfl, hpM.tree.1, fun s _ => Or.inr List.nil_prefix⟩
    | succ n ih => rw [hDs]; exact (hnx _ _ ih (g n)).1
  have hstep : ∀ g n, (D g (n + 1)).1 ⊆ R (D g n).1 ∧ (D g n).2 <+: (D g (n + 1)).2 ∧
      n + 1 ≤ (D g (n + 1)).2.length ∧
      treeAlpha S (R (D g n).1) < treeAlpha S (D g (n + 1)).1 ∧
      (treeCode S (D g (n + 1)).1).2 (treeAlpha S (R (D g n).1)) = g n := by
    intro g n
    rw [hDs]
    exact (hnx _ _ (hinv g n) (g n)).2
  have hcongr : ∀ g g' n, (∀ m < n, g m = g' m) → D g n = D g' n := by
    intro g g' n h
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [hDs, hDs, ih fun m hm => h m (hm.trans (Nat.lt_succ_self n)), h n (Nat.lt_succ_self n)]
  have hsub : ∀ g n, (D g (n + 1)).1 ⊆ (D g n).1 := fun g n =>
    (hstep g n).1.trans (prune_subset _ _)
  have hanti : ∀ g {k N : ℕ}, k ≤ N → (D g N).1 ⊆ (D g k).1 := by
    intro g k N h
    induction N, h using Nat.le_induction with
    | base => exact subset_rfl
    | succ N _ ih => exact (hsub g N).trans ih
  -- codes along a binary sequence
  let c : (ℕ → Bool) → ℕ → Code := fun g n => treeCode S (D g n).1
  have hcmono : ∀ g n, CodeLE (c g n) (c g (n + 1)) := fun g n =>
    codeLE_treeCode hS (hinv g n).1 (hinv g (n + 1)).1 (hsub g n)
  have hcbdd : ∀ g, BddAbove (range fun n => (c g n).1) := by
    intro g
    obtain ⟨γ, -, hγ⟩ := exists_bound_lt_dOrd fun n => treeAlpha_lt hS (hinv g n).1
    exact ⟨γ, by rintro _ ⟨n, rfl⟩; exact hγ n⟩
  have hinc : ∀ g g', g ≠ g' → ∀ e, CodeLE (limCode (c g)) e → CodeLE (limCode (c g')) e →
      False := by
    intro g g' hne e h1 h2
    have hex : ∃ n, g n ≠ g' n := by
      by_contra h
      push Not at h
      exact hne (funext h)
    set n := Nat.find hex
    have hn : g n ≠ g' n := Nat.find_spec hex
    have heq : D g n = D g' n := hcongr g g' n fun m hm => by
      by_contra h
      exact Nat.find_min hex hm h
    obtain ⟨-, -, -, hlt1, hb1⟩ := hstep g n
    obtain ⟨-, -, -, hlt2, hb2⟩ := hstep g' n
    rw [← heq] at hlt2 hb2
    have e1 := ((codeLE_limCode (hcmono g) (hcbdd g) (n + 1)).trans h1).2 _ hlt1
    have e2 := ((codeLE_limCode (hcmono g') (hcbdd g') (n + 1)).trans h2).2 _ hlt2
    change (treeCode S (D g (n + 1)).1).2 _ = e.2 _ at e1
    change (treeCode S (D g' (n + 1)).1).2 _ = e.2 _ at e2
    rw [hb1] at e1
    rw [hb2] at e2
    exact hn (e1.trans e2.symm)
  obtain ⟨g, hfresh⟩ := exists_fresh_code hinc hsm
  -- the branch along `g`
  have htmono : ∀ n, (D g n).2 <+: (D g (n + 1)).2 := fun n => (hstep g n).2.1
  have htlen : ∀ n, n ≤ (D g n).2.length := by
    intro n
    cases n with
    | zero => exact Nat.zero_le _
    | succ n => exact (hstep g n).2.2.1
  obtain ⟨f, hf⟩ := exists_limit_of_prefix_chain htmono htlen
  have hbr : ∀ k, IsBranch (D g k).1 f := by
    intro k m
    have h1 : pre f m <+: (D g (max k m)).2 :=
      (hf m).trans (prefix_chain htmono (le_max_right k m))
    exact (hinv g k).1.tree.mem_of_prefix (hanti g (le_max_left k m) (hinv g _).2.2.1) h1
  have hfp : IsBranch p f := hbr 0
  have hfmono : StrictMono f := hpmono f hfp
  refine ⟨f, hfp.mono hpT, ?_⟩
  -- every member is handled at some stage
  have hhandled : ∀ x ∈ G, ∃ N, Handled (c g N) x.2 := by
    intro x hx
    have hfx := hfresh x hx
    by_cases hle : CodeLE x.2 (limCode (c g))
    · have hlt : x.2.1 < (limCode (c g)).1 := by
        refine lt_of_le_of_ne hle.1 fun heq => hfx ⟨heq.ge, fun ζ hζ => ?_⟩
        exact (hle.2 ζ (heq ▸ hζ)).symm
      obtain ⟨N, hN⟩ := exists_lt_of_lt_limCode (hcbdd g) hlt
      refine ⟨N, Or.inl ⟨hN.le, fun ζ hζ => ?_⟩⟩
      exact (hle.2 ζ hζ).trans ((codeLE_limCode (hcmono g) (hcbdd g) N).2 ζ
        (hζ.trans hN)).symm
    · obtain ⟨ζ, hζx, hζl, hne⟩ := exists_diff_of_not_codeLE hle hfx
      obtain ⟨N, hN⟩ := exists_lt_of_lt_limCode (hcbdd g) hζl
      refine ⟨N, Or.inr ⟨ζ, hN, hζx, ?_⟩⟩
      rw [(codeLE_limCode (hcmono g) (hcbdd g) N).2 ζ hN]
      exact hne
  rintro ⟨F, hF, hfin⟩
  have hFN : ∀ A ∈ F, ∃ N, ∃ x ∈ G, x.1 = A ∧ Handled (c g N) x.2 := by
    intro A hA
    obtain ⟨x, hx, rfl⟩ := hF hA
    obtain ⟨N, hN⟩ := hhandled x hx
    exact ⟨N, x, hx, rfl, hN⟩
  choose N hN using hFN
  set M := F.attach.sup fun A => N A.val A.property
  have hM : ∀ A ∈ F, ∃ x ∈ G, x.1 = A ∧ Handled (treeCode S (D g M).1) x.2 := by
    intro A hA
    obtain ⟨x, hx, hxA, hh⟩ := hN A hA
    refine ⟨x, hx, hxA, hh.mono (codeLE_chain (hcmono g) ?_)⟩
    exact Finset.le_sup (f := fun A : F => N A.val A.property) (Finset.mem_attach _ ⟨A, hA⟩)
  have hfR : IsBranch (R (D g M).1) f := (hbr (M + 1)).mono (hstep g M).1
  exact hGb _ (hinv g M).1 (hinv g M).2.1 f hfR hfmono F hM hfin

end Branch

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
