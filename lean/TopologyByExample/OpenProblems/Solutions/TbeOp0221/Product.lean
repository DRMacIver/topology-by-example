/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Comb
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.BIrred

/-!
# The product of the two sober dcpos is not sober

In `P₁ × P₂`, the lower set `A` of the diagonal tops `(t, t)` is Scott-closed and irreducible
but has no greatest element, so the Scott space of `P₁ × P₂` is not sober.

Closedness reduces to one coordinate at a time: for each element `y` of `P₂`, the lower set in
`P₁` of the tops above `y` is Scott-closed, and symmetrically. Irreducibility comes from the
irreducibility of `B` through the diagonal map `B → P₁ × P₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- The tops above an element of `Ext σ`. -/
def aboveE (x : Ext σ) : Set (ℕ × ℕ) := {t | x ≤ Ext.base (tp t)}

/-- A set of tops met finitely often by every chain is catcher-free. -/
theorem catcherFree_of_finite {Y : Set (ℕ × ℕ)} (h : ∀ i, {n | σ i n ∈ Y}.Finite) :
    CatcherFree σ Y := by
  rintro ⟨i, hi⟩
  obtain ⟨K, hK⟩ := (h i).bddAbove
  obtain ⟨n, hn, hy⟩ := hi (K + 1)
  have := hK hy
  omega

/-- A set of tops of bounded levels is catcher-free for the first dcpo. -/
theorem catcherFree_of_level_le {Y : Set (ℕ × ℕ)} {N : ℕ} (h : ∀ t ∈ Y, t.2 ≤ N) :
    CatcherFree σ₁ Y := by
  rintro ⟨g, hg⟩
  obtain ⟨n, hn, hy⟩ := hg (N + 1)
  have := h _ hy
  simp only [σ₁] at this
  omega

/-- The tops above an element of `Ext σ` are approximation-closed, provided each chain meets
each block at each level at most once. -/
theorem approxClosed_aboveE
    (hσ : ∀ i a b ℓ (w w' : Word), (code a b w, ℓ) ∈ range (σ i) →
      (code a b w', ℓ) ∈ range (σ i) → w = w') (x : Ext σ) : ApproxClosed (aboveE x) := by
  rcases Ext.cases' x with ⟨i, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · rintro ⟨m, n'⟩ h
    exfalso
    obtain ⟨a, b, ℓ, -, hinf⟩ := h.exists_infinite
    have mem : ∀ w, w ∈ {w : Word | (code a b w, ℓ) ∈ aboveE (Ext.chain i n : Ext σ)} →
        (code a b w, ℓ) ∈ range (σ i) := by
      intro w hw
      obtain ⟨n'', -, he⟩ := Ext.chain_le_base.mp hw
      exact ⟨n'', (tp_le_tp_iff.mp he.le).symm⟩
    exact hinf (Set.Subsingleton.finite fun w hw w' hw' ↦ hσ i a b ℓ w w' (mem w hw) (mem w' hw'))
  · exact approxClosed_above b
  · intro t h
    exact absurd (h.mono fun s (hs : (Ext.top : Ext σ) ≤ Ext.base (tp s)) ↦
      absurd hs Ext.not_top_le_base) (not_approx_empty t)

/-- A chain of the first dcpo meets each block at each level at most once. -/
theorem σ₁_block (g : ℕ → ℕ) (a b ℓ : ℕ) (w w' : Word) (h : (code a b w, ℓ) ∈ range (σ₁ g))
    (h' : (code a b w', ℓ) ∈ range (σ₁ g)) : w = w' := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨n', hn'⟩ := h'
  simp only [σ₁, Prod.mk.injEq] at hn hn'
  obtain ⟨h1, rfl⟩ := hn
  obtain ⟨h2, rfl⟩ := hn'
  exact (code_inj (h1.symm.trans h2)).2.2

/-- A chain of the second dcpo meets each block at each level at most once. -/
theorem σ₂_block (p : ℕ × (ℕ → Word)) (a b ℓ : ℕ) (w w' : Word)
    (h : (code a b w, ℓ) ∈ range (σ₂ p)) (h' : (code a b w', ℓ) ∈ range (σ₂ p)) : w = w' := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨n', hn'⟩ := h'
  obtain ⟨h1, h2, h3⟩ := code_inj (congrArg Prod.fst hn)
  obtain ⟨h1', h2', h3'⟩ := code_inj (congrArg Prod.fst hn')
  have : n = n' := by
    rw [← Nat.pair_unpair n, ← Nat.pair_unpair n', h1, h2, h1', h2']
  rw [← h3, ← h3', this]

/-- The tops above an element of `B` lie in boundedly many levels. -/
theorem above_level (b : BElt) : ∃ N, ∀ t ∈ above b, t.2 ≤ N := by
  cases b with
  | top m n =>
    refine ⟨n, fun t ht ↦ ?_⟩
    obtain ⟨-, h⟩ := top_le_top.mp ht
    omega
  | num m n a b k =>
    refine ⟨n + 1, fun t ht ↦ ?_⟩
    rcases ht with ⟨-, h⟩ | ⟨-, h, -⟩ | ⟨-, -, h, -⟩ <;> omega
  | word m n a b w =>
    refine ⟨n + 1, fun t ht ↦ ?_⟩
    rcases ht with ⟨-, h⟩ | ⟨-, h, -⟩ <;> omega

/-- The tops above an element of `B` are its home top and tops of a single block. -/
theorem above_block (b : BElt) :
    ∃ h : ℕ × ℕ, ∃ a c, ∀ t ∈ above b, t = h ∨ ∃ w, t.1 = code a c w := by
  cases b with
  | top m n =>
    refine ⟨(m, n), 0, 0, fun t ht ↦ Or.inl ?_⟩
    obtain ⟨h1, h2⟩ := top_le_top.mp ht
    exact Prod.ext h1.symm h2.symm
  | num m n a b k =>
    refine ⟨(m, n), a, b, fun t ht ↦ ?_⟩
    rcases ht with ⟨h1, h2⟩ | ⟨-, -, k', -, h⟩ | ⟨s, -, -, k', -, h⟩
    · exact Or.inl (Prod.ext h1 h2)
    · exact Or.inr ⟨_, h⟩
    · exact Or.inr ⟨_, h⟩
  | word m n a b w =>
    refine ⟨(m, n), a, b, fun t ht ↦ ?_⟩
    rcases ht with ⟨h1, h2⟩ | ⟨-, -, w', -, h⟩
    · exact Or.inl (Prod.ext h1 h2)
    · exact Or.inr ⟨_, h⟩

/-- The tops above an element of `P₂` are catcher-free for `P₁`. -/
theorem catcherFree₁ (y : P₂) : CatcherFree σ₁ (aboveE y) := by
  rcases Ext.cases' y with ⟨p, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · refine catcherFree_of_level_le (N := p.1) fun t ht ↦ ?_
    obtain ⟨n', -, he⟩ := Ext.chain_le_base.mp ht
    rw [tp_le_tp_iff.mp he.le]
    exact le_rfl
  · obtain ⟨N, hN⟩ := above_level b
    exact catcherFree_of_level_le hN
  · exact catcherFree_of_level_le (N := 0) fun t (ht : (Ext.top : P₂) ≤ Ext.base (tp t)) ↦
      absurd ht Ext.not_top_le_base

/-- The tops above an element of `P₁` are catcher-free for `P₂`. -/
theorem catcherFree₂ (x : P₁) : CatcherFree σ₂ (aboveE x) := by
  rcases Ext.cases' x with ⟨g, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · refine catcherFree_of_finite fun p ↦ Set.Subsingleton.finite fun n₁ h₁ n₂ h₂ ↦ ?_
    have key : ∀ n', σ₂ p n' ∈ aboveE (Ext.chain g n : P₁) → σ₂ p n' = σ₁ g p.1 := by
      intro n' h
      obtain ⟨m, -, he⟩ := Ext.chain_le_base.mp h
      have e := tp_le_tp_iff.mp he.le
      have hm : m = p.1 := by
        have := congrArg Prod.snd e
        simpa [σ₁, σ₂] using this.symm
      rw [e, hm]
    exact σ₂_injective p ((key n₁ h₁).trans (key n₂ h₂).symm)
  · obtain ⟨h, a, c, hb⟩ := above_block b
    refine catcherFree_of_finite fun p ↦ ?_
    refine (((Set.finite_singleton h).preimage (σ₂_injective p).injOn).union
      (Set.finite_singleton (Nat.pair a c))).subset fun n hn ↦ ?_
    rcases hb _ hn with e | ⟨w, e⟩
    · exact Or.inl e
    · right
      obtain ⟨h1, h2, -⟩ := code_inj e
      rw [mem_singleton_iff, ← Nat.pair_unpair n, h1, h2]
  · exact catcherFree_of_finite fun p ↦ Set.finite_empty.subset
      fun n (hn : (Ext.top : P₁) ≤ Ext.base (tp (σ₂ p n))) ↦ absurd hn Ext.not_top_le_base

/-- For `y` in `P₂`, the lower set in `P₁` of the tops above `y` is Scott-closed. -/
theorem scottClosed_gen₁ (y : P₂) : ScottClosed (Ext.gen σ₁ (aboveE y)) :=
  Ext.scottClosed_gen σ₁_injective (approxClosed_aboveE σ₂_block y) (catcherFree₁ y)

/-- For `x` in `P₁`, the lower set in `P₂` of the tops above `x` is Scott-closed. -/
theorem scottClosed_gen₂ (x : P₁) : ScottClosed (Ext.gen σ₂ (aboveE x)) :=
  Ext.scottClosed_gen σ₂_injective (approxClosed_aboveE σ₁_block x) (catcherFree₂ x)

/-- The lower set of the diagonal tops of `P₁ × P₂`. -/
def diagSet : Set (P₁ × P₂) := {p | ∃ t, p.1 ≤ Ext.base (tp t) ∧ p.2 ≤ Ext.base (tp t)}

/-- The lower set of the diagonal tops is Scott-closed. -/
theorem scottClosed_diagSet : ScottClosed diagSet := by
  refine ⟨fun a b hba ⟨t, h1, h2⟩ ↦ ⟨t, hba.1.trans h1, hba.2.trans h2⟩, ?_⟩
  rintro d hd hne hdir ⟨x, y⟩ hxy
  obtain ⟨hx, hy⟩ := isLUB_prod.mp hxy
  simp only at hx hy
  have step1 : ∀ e0 ∈ d, ∃ t, x ≤ Ext.base (tp t) ∧ e0.2 ≤ Ext.base (tp t) := by
    intro e0 he0
    have hsub : Prod.fst '' {e | e ∈ d ∧ e0 ≤ e} ⊆ Ext.gen σ₁ (aboveE e0.2) := by
      rintro _ ⟨e, ⟨he, hle⟩, rfl⟩
      obtain ⟨t, h1, h2⟩ := hd he
      exact ⟨t, hle.2.trans h2, h1⟩
    have hdir1 : DirectedOn (· ≤ ·) (Prod.fst '' {e | e ∈ d ∧ e0 ≤ e}) := by
      rintro _ ⟨e, ⟨he, h0e⟩, rfl⟩ _ ⟨f, ⟨hf, h0f⟩, rfl⟩
      obtain ⟨g, hg, heg, hfg⟩ := hdir e he f hf
      exact ⟨g.1, ⟨g, ⟨hg, h0e.trans heg⟩, rfl⟩, heg.1, hfg.1⟩
    have hlub : IsLUB (Prod.fst '' {e | e ∈ d ∧ e0 ≤ e}) x := by
      refine ⟨?_, fun u hu ↦ hx.2 ?_⟩
      · rintro _ ⟨e, ⟨he, -⟩, rfl⟩
        exact hx.1 ⟨e, he, rfl⟩
      · rintro _ ⟨e, he, rfl⟩
        obtain ⟨g, hg, h0g, heg⟩ := hdir e0 he0 e he
        exact heg.1.trans (hu ⟨g, ⟨hg, h0g⟩, rfl⟩)
    obtain ⟨t, ht, hxt⟩ := (scottClosed_gen₁ e0.2).2 hsub ⟨e0.1, e0, ⟨he0, le_rfl⟩, rfl⟩ hdir1 hlub
    exact ⟨t, hxt, ht⟩
  have hsub : Prod.snd '' d ⊆ Ext.gen σ₂ (aboveE x) := by
    rintro _ ⟨e, he, rfl⟩
    obtain ⟨t, h1, h2⟩ := step1 e he
    exact ⟨t, h1, h2⟩
  have hdir2 : DirectedOn (· ≤ ·) (Prod.snd '' d) := by
    rintro _ ⟨e, he, rfl⟩ _ ⟨f, hf, rfl⟩
    obtain ⟨g, hg, h1, h2⟩ := hdir e he f hf
    exact ⟨g.2, ⟨g, hg, rfl⟩, h1.2, h2.2⟩
  obtain ⟨t, hxt, hyt⟩ := (scottClosed_gen₂ x).2 hsub (hne.image _) hdir2 hy
  exact ⟨t, hxt, hyt⟩

/-- The diagonal embedding of `B` into `P₁ × P₂`. -/
def diag (b : BElt) : P₁ × P₂ := (Ext.base b, Ext.base b)

/-- The diagonal embedding is monotone. -/
theorem diag_mono {b c : BElt} (h : b ≤ c) : diag b ≤ diag c :=
  ⟨Ext.base_le_base.mpr h, Ext.base_le_base.mpr h⟩

/-- Preimages of Scott-closed sets under the diagonal embedding are Scott-closed. -/
theorem scottClosed_preimage_diag {F : Set (P₁ × P₂)} (hF : ScottClosed F) :
    ScottClosed (diag ⁻¹' F) := by
  refine ⟨fun b c hcb hb ↦ hF.1 (diag_mono hcb) hb, ?_⟩
  intro D hD hne hdir x hx
  refine hF.2 (d := diag '' D) (by rintro _ ⟨b, hb, rfl⟩; exact hD hb) (hne.image _) ?_ ?_
  · rintro _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
    obtain ⟨e, he, h1, h2⟩ := hdir b hb c hc
    exact ⟨diag e, ⟨e, he, rfl⟩, diag_mono h1, diag_mono h2⟩
  · refine ⟨?_, fun u hu ↦ ⟨?_, ?_⟩⟩
    · rintro _ ⟨b, hb, rfl⟩; exact diag_mono (hx.1 hb)
    · exact (Ext.isLUB_base hne hx).2 (by rintro _ ⟨b, hb, rfl⟩; exact (hu ⟨b, hb, rfl⟩).1)
    · exact (Ext.isLUB_base hne hx).2 (by rintro _ ⟨b, hb, rfl⟩; exact (hu ⟨b, hb, rfl⟩).2)

/-- The lower set of the diagonal tops is irreducible. -/
theorem ordIrred_diagSet : OrdIrred diagSet := by
  refine ⟨⟨diag (tp (0, 0)), (0, 0), le_rfl, le_rfl⟩, fun F₁ F₂ h₁ h₂ hcov ↦ ?_⟩
  have hcov' : ∀ t, tp t ∈ diag ⁻¹' F₁ ∨ tp t ∈ diag ⁻¹' F₂ := fun t ↦
    hcov ⟨t, le_rfl, le_rfl⟩
  have key : ∀ F : Set (P₁ × P₂), ScottClosed F → (∀ t, tp t ∈ diag ⁻¹' F) → diagSet ⊆ F :=
    fun F hF h p ⟨t, h1, h2⟩ ↦ hF.1 (show p ≤ diag (tp t) from ⟨h1, h2⟩) (h t)
  rcases tops_irred (scottClosed_preimage_diag h₁) (scottClosed_preimage_diag h₂) hcov' with
    h | h
  · exact Or.inl (key F₁ h₁ h)
  · exact Or.inr (key F₂ h₂ h)

/-- The lower set of the diagonal tops has no greatest element. -/
theorem diagSet_noGreatest : ∀ p ∈ diagSet, ∃ q ∈ diagSet, ¬ q ≤ p := by
  rintro p ⟨t, h1, -⟩
  refine ⟨diag (tp (t.1 + 1, t.2)), ⟨_, le_rfl, le_rfl⟩, fun hq ↦ ?_⟩
  have := tp_le_tp_iff.mp (Ext.base_le_base.mp (hq.1.trans h1))
  have := congrArg Prod.fst this
  simp at this

/-- The Scott space of `P₁ × P₂` is not sober. -/
theorem not_sober_prod : ¬ @IsSoberSpace (P₁ × P₂) (scottTop (P₁ × P₂)) :=
  not_isSoberSpace_of scottClosed_diagSet ordIrred_diagSet diagSet_noGreatest

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
