/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Lemma36
public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Lemma37

/-!
# Kunen's normal form theorem

Over a finite field `K`, every `n`-ary sequence `X` in a vector space is, on the good sets of
some condition, a linear combination of simple derived sequences of a finite system that is
independent on that condition (`exists_normalForm`). The proof is by induction on `n`, passing
to the quotient of the ultrapower by the constants (Kunen's Lemma 3.3 and Theorem 3.4). Kunen
works with the sets of a Ramsey ultrafilter; here conditions over an arbitrary ultrafilter take
their place, and the infinite set is extracted afterwards (`exists_normalForm_seq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

universe v w

variable {K : Type w} [Field K] {u : Ultrafilter ℕ}

section Aux

variable {E : Type*} [AddCommGroup E] [Module K E]

variable (K u) in
/-- The hat of a sequence of any arity (junk for arity `0`). -/
def hatSeq : Seq E → Seq (UQuot K E u)
  | ⟨0, _⟩ => ⟨0, 0⟩
  | ⟨m + 1, w⟩ => ⟨m, hatQ K u w⟩

/-- The hat system is contained in the image of the system under `hatSeq`. -/
theorem hatSet_subset_image (W : Set (Seq E)) : hatSet K u W ⊆ hatSeq K u '' W := by
  rintro s ⟨m, w, hw, rfl⟩
  exact ⟨_, hw, rfl⟩

/-- The hat system of a finite system is finite. -/
theorem hatSet_finite {W : Set (Seq E)} (hW : W.Finite) : (hatSet K u W).Finite :=
  (hW.image _).subset (hatSet_subset_image W)

/-- Taking hats is monotone. -/
theorem hatSet_mono {W W' : Set (Seq E)} (h : W ⊆ W') : hatSet K u W ⊆ hatSet K u W' := by
  rintro s ⟨m, w, hw, rfl⟩
  exact ⟨m, w, h hw, rfl⟩

omit [AddCommGroup E] in
theorem simpleDerived_mono {W W' : Set (Seq E)} (h : W ⊆ W') (n : ℕ) :
    simpleDerived W n ⊆ simpleDerived W' n := by
  rintro Y ⟨w, hw, ι, hι, rfl⟩
  exact ⟨w, h hw, ι, hι, rfl⟩

/-- The `0`-ary members of a system independent on a condition are independent vectors. -/
theorem linearIndepOn_zeroVecs {C : Cond u} {W : Set (Seq E)} (h : C.IndepOn K W) :
    LinearIndepOn K id (zeroVecs W) := by
  have h0 := h ∅ (Cond.good_empty C)
  let f : zeroVecs W → FamIdx W ((∅ : Finset ℕ) : Set ℕ) := fun e =>
    ⟨⟨⟨0, fun _ => e.val⟩, Fin.elim0⟩, e.property, fun i => i.elim0, fun i => i.elim0⟩
  have hf : Function.Injective f := by
    intro e e' hee'
    have := congrArg (fun p : FamIdx W ((∅ : Finset ℕ) : Set ℕ) => fam W _ p) hee'
    exact Subtype.ext this
  exact h0.comp f hf

/-- Composing with `Fin.init` sends derived sequences to derived sequences. -/
theorem comp_init_mem_span {W : Set (Seq E)} {n : ℕ} {Z : (Fin n → ℕ) → E}
    (hZ : Z ∈ Submodule.span K (simpleDerived W n)) :
    (fun α : Fin (n + 1) → ℕ => Z (Fin.init α)) ∈ Submodule.span K (simpleDerived W (n + 1)) := by
  induction hZ using Submodule.span_induction with
  | mem Y hY =>
    obtain ⟨w, hw, ι, hι, rfl⟩ := hY
    exact Submodule.subset_span ⟨w, hw, Fin.castSucc ∘ ι, Fin.strictMono_castSucc.comp hι, rfl⟩
  | zero => exact Submodule.zero_mem _
  | add Y Y' _ _ hY hY' => exact Submodule.add_mem _ hY hY'
  | smul c Y _ hY => exact Submodule.smul_mem _ c hY

/-- The `0`-ary sequences with values in the span of the `0`-ary members are derived. -/
theorem const_mem_span {W : Set (Seq E)} {x : E} (hx : x ∈ Submodule.span K (zeroVecs W)) :
    (fun _ : Fin 0 → ℕ => x) ∈ Submodule.span K (simpleDerived W 0) := by
  let c : E →ₗ[K] ((Fin 0 → ℕ) → E) := LinearMap.pi fun _ => LinearMap.id
  have : Submodule.map c (Submodule.span K (zeroVecs W)) ≤
      Submodule.span K (simpleDerived W 0) := by
    rw [Submodule.map_span, Submodule.span_le]
    rintro Y ⟨e, he, rfl⟩
    exact Submodule.subset_span ⟨⟨0, fun _ => e⟩, he, Fin.elim0, fun i => i.elim0, rfl⟩
  exact this (Submodule.mem_map_of_mem hx)

/-- The extension of a strictly increasing `ι` by the last position. -/
def snocLast {m n : ℕ} (ι : Fin m → Fin n) : Fin (m + 1) → Fin (n + 1) :=
  Fin.snoc (Fin.castSucc ∘ ι) (Fin.last n)

/-- `snocLast` preserves strict monotonicity. -/
theorem strictMono_snocLast {m n : ℕ} {ι : Fin m → Fin n} (hι : StrictMono ι) :
    StrictMono (snocLast ι) := by
  intro i j hij
  refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
  · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
    simp [snocLast, Fin.castSucc_lt_last]
  · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
    · exact absurd hij (not_lt.2 (Fin.le_last _))
    · simpa [snocLast] using hι (Fin.castSucc_lt_castSucc_iff.1 hij)

/-- Composing an extended tuple with `snocLast ι` extends the composite. -/
theorem snoc_comp_snocLast {m n : ℕ} (ι : Fin m → Fin n) (t : Fin n → ℕ) (β : ℕ) :
    (Fin.snoc t β : Fin (n + 1) → ℕ) ∘ snocLast ι = Fin.snoc (t ∘ ι) β := by
  funext i
  refine Fin.lastCases ?_ (fun i => ?_) i
  · simp [snocLast]
  · simp [snocLast]

/-- Linear combinations of simple derived sequences of the hat of a system are hats of linear
combinations of simple derived sequences of the system. -/
theorem exists_hatQ_eq {W : Set (Seq E)} {n : ℕ} {Y' : (Fin n → ℕ) → UQuot K E u}
    (hY' : Y' ∈ Submodule.span K (simpleDerived (hatSet K u W) n)) :
    ∃ Y ∈ Submodule.span K (simpleDerived W (n + 1)), hatQ K u Y = Y' := by
  induction hY' using Submodule.span_induction with
  | mem Y hY =>
    obtain ⟨s, ⟨m, w, hw, rfl⟩, ι, hι, rfl⟩ := hY
    refine ⟨fun α => w (α ∘ snocLast ι),
      Submodule.subset_span ⟨⟨m + 1, w⟩, hw, snocLast ι, strictMono_snocLast hι, rfl⟩, ?_⟩
    funext t
    simp only [hatQ, hat, snoc_comp_snocLast]
  | zero => exact ⟨0, Submodule.zero_mem _, funext fun t => hatQ_zero u t⟩
  | add Y Y' _ _ hY hY' =>
    obtain ⟨Z, hZ, rfl⟩ := hY
    obtain ⟨Z', hZ', rfl⟩ := hY'
    exact ⟨Z + Z', Submodule.add_mem _ hZ hZ', funext fun t => hatQ_add u Z Z' t⟩
  | smul c Y _ hY =>
    obtain ⟨Z, hZ, rfl⟩ := hY
    exact ⟨c • Z, Submodule.smul_mem _ c hZ, funext fun t => hatQ_smul u c Z t⟩

/-- Every `m`-ary sequence in the quotient is the hat of an `(m+1)`-ary sequence. -/
theorem exists_hatQ_eq_seq {m : ℕ} (q : (Fin m → ℕ) → UQuot K E u) :
    ∃ L : (Fin (m + 1) → ℕ) → E, hatQ K u L = q := by
  have : ∀ t, ∃ g : ℕ → E, Submodule.mkQ _ ((g : Germ (u : Filter ℕ) E)) = q t := by
    intro t
    obtain ⟨x, hx⟩ := Submodule.mkQ_surjective _ (q t)
    induction x using Germ.inductionOn with
    | h g => exact ⟨g, hx⟩
  choose g hg using this
  refine ⟨fun α => g (Fin.init α) (α (Fin.last m)), funext fun t => ?_⟩
  rw [← hg t, hatQ, hat]
  simp only [Fin.init_snoc, Fin.snoc_last]

end Aux

/-- The extended system in the induction step: the old members together with lifts of the new
members of a system in the quotient. -/
def liftSys {E : Type*} [AddCommGroup E] [Module K E] (V : Set (Seq E))
    (VQ : Set (Seq (UQuot K E u)))
    (L : ∀ s : Seq (UQuot K E u), (Fin (s.1 + 1) → ℕ) → E) : Set (Seq E) :=
  V ∪ (fun s => (⟨s.1 + 1, L s⟩ : Seq E)) '' (VQ \ hatSet K u V)

section Step

variable {E : Type*} [AddCommGroup E] [Module K E] {V : Set (Seq E)}
  {VQ : Set (Seq (UQuot K E u))} {L : ∀ s : Seq (UQuot K E u), (Fin (s.1 + 1) → ℕ) → E}

/-- Members of positive arity of the extended system are old members or lifts. -/
theorem mem_liftSys_succ (hL : ∀ s, hatQ K u (L s) = s.2) {m : ℕ}
    {w : (Fin (m + 1) → ℕ) → E} (h : (⟨m + 1, w⟩ : Seq E) ∈ liftSys V VQ L) :
    (⟨m + 1, w⟩ : Seq E) ∈ V ∨
      ∃ s ∈ VQ, s ∉ hatSet K u V ∧ (⟨s.1 + 1, L s⟩ : Seq E) = ⟨m + 1, w⟩ ∧
        (⟨m, hatQ K u w⟩ : Seq (UQuot K E u)) = s := by
  rcases h with h | ⟨s, ⟨hs, hs'⟩, he⟩
  · exact Or.inl h
  · right
    refine ⟨s, hs, hs', he, ?_⟩
    obtain ⟨m', q⟩ := s
    simp only [Sigma.mk.inj_iff, Nat.add_right_cancel_iff] at he
    obtain ⟨rfl, he⟩ := he
    rw [← eq_of_heq he, hL]

/-- The hat system of the extended system is the given system in the quotient. -/
theorem hatSet_liftSys (hL : ∀ s, hatQ K u (L s) = s.2) (hV : hatSet K u V ⊆ VQ) :
    hatSet K u (liftSys V VQ L) = VQ := by
  apply subset_antisymm
  · rintro s ⟨m, w, hw, rfl⟩
    rcases mem_liftSys_succ hL hw with hw | ⟨s', hs', -, -, he⟩
    · exact hV ⟨m, w, hw, rfl⟩
    · rw [he]; exact hs'
  · intro s hs
    by_cases hsV : s ∈ hatSet K u V
    · exact hatSet_mono Set.subset_union_left hsV
    · refine ⟨s.1, L s, Or.inr ⟨s, ⟨hs, hsV⟩, rfl⟩, ?_⟩
      rw [hL]

/-- Taking hats is injective on the extended system. -/
theorem hatInj_liftSys (hL : ∀ s, hatQ K u (L s) = s.2) (hinj : HatInj K u V) :
    HatInj K u (liftSys V VQ L) := by
  intro m w w' hw hw' hww'
  rcases mem_liftSys_succ hL hw with hw | ⟨s, -, hsn, hsw, hs⟩ <;>
    rcases mem_liftSys_succ hL hw' with hw' | ⟨s', -, hsn', hsw', hs'⟩
  · exact hinj m w w' hw hw' hww'
  · exact absurd ⟨m, w, hw, by rw [← hs', hww']⟩ hsn'
  · exact absurd ⟨m, w', hw', by rw [← hs, hww']⟩ hsn
  · have : s = s' := by rw [← hs, ← hs', hww']
    subst this
    have h := hsw.symm.trans hsw'
    simp only [Sigma.mk.inj_iff, heq_eq_eq, true_and] at h
    exact h

/-- The extended system has the same `0`-ary members. -/
theorem zeroVecs_liftSys : zeroVecs (liftSys V VQ L) = zeroVecs V := by
  ext e
  constructor
  · rintro (h | ⟨s, -, he⟩)
    · exact h
    · simp only [Sigma.mk.inj_iff] at he
      exact absurd he.1 (Nat.succ_ne_zero _)
  · exact fun h => Or.inl h

/-- The extended system of finite systems is finite. -/
theorem liftSys_finite (hV : V.Finite) (hVQ : VQ.Finite) : (liftSys V VQ L).Finite :=
  hV.union ((hVQ.subset Set.sdiff_subset).image _)

end Step

variable [Finite K]

/-- **Kunen's Lemma 3.3** (condition form): given a finite system independent on a condition,
every `n`-ary sequence is derived, on some condition, from a finite extension of the system
independent on that condition. -/
theorem exists_normalForm_aux (hu : (u : Filter ℕ) ≤ cofinite) (n : ℕ) :
    ∀ {E : Type v} [AddCommGroup E] [Module K E] (V : Set (Seq E)), V.Finite →
      ∀ C₀ : Cond u, C₀.IndepOn K V → ∀ X : (Fin n → ℕ) → E,
        ∃ (C : Cond u) (V' : Set (Seq E)), V ⊆ V' ∧ V'.Finite ∧ C.IndepOn K V' ∧
          C.DerivedOn K V' X := by
  induction n with
  | zero =>
    intro E _ _ V hV C₀ hC₀ X
    have hX : ∀ α : Fin 0 → ℕ, X α = X Fin.elim0 := fun α => congrArg X (funext fun i => i.elim0)
    obtain ⟨hhat, hinj⟩ := hatSet_indepOn_of_indepOn hu hC₀
    by_cases hx : X Fin.elim0 ∈ Submodule.span K (zeroVecs V)
    · refine ⟨C₀, V, le_rfl, hV, hC₀, fun _ => X Fin.elim0, const_mem_span hx, fun α _ => hX α⟩
    · let V' := insert (⟨0, fun _ => X Fin.elim0⟩ : Seq E) V
      have hhat' : hatSet K u V' = hatSet K u V := by
        apply subset_antisymm
        · rintro s ⟨m, w, hw, rfl⟩
          rcases hw with hw | hw
          · simp only [Sigma.mk.inj_iff] at hw
            exact absurd hw.1 (Nat.succ_ne_zero _)
          · exact ⟨m, w, hw, rfl⟩
        · exact hatSet_mono (Set.subset_insert _ _)
      have hinj' : HatInj K u V' := by
        intro m w w' hw hw' h
        rcases hw with hw | hw
        · simp only [Sigma.mk.inj_iff] at hw
          exact absurd hw.1 (Nat.succ_ne_zero _)
        rcases hw' with hw' | hw'
        · simp only [Sigma.mk.inj_iff] at hw'
          exact absurd hw'.1 (Nat.succ_ne_zero _)
        exact hinj m w w' hw hw' h
      have hzero' : LinearIndepOn K id (zeroVecs V') := by
        have : zeroVecs V' = insert (X Fin.elim0) (zeroVecs V) := by
          ext e
          simp only [zeroVecs, V', Set.mem_insert_iff, Set.mem_ofPred_eq, Sigma.mk.inj_iff,
            heq_eq_eq, true_and]
          constructor
          · rintro (h | h)
            · exact Or.inl (congrFun h Fin.elim0)
            · exact Or.inr h
          · rintro (h | h)
            · exact Or.inl (funext fun _ => h)
            · exact Or.inr h
        rw [this]
        exact (linearIndepOn_zeroVecs hC₀).id_insert hx
      obtain ⟨C, hC⟩ := exists_indepOn_of_hatSet (hV.insert _) hinj' (hhat' ▸ hhat) hzero'
      refine ⟨C, V', Set.subset_insert _ _, hV.insert _, hC, fun _ => X Fin.elim0,
        Submodule.subset_span ⟨⟨0, fun _ => X Fin.elim0⟩, Set.mem_insert _ _, Fin.elim0,
          fun i => i.elim0, rfl⟩, fun α _ => hX α⟩
  | succ n ih =>
    intro E _ _ V hV C₀ hC₀ X
    obtain ⟨hhat, hinj⟩ := hatSet_indepOn_of_indepOn hu hC₀
    -- the induction hypothesis in the quotient of the ultrapower
    obtain ⟨C₁, VQ, hVQ, hVQf, hC₁, Y', hY', hXY'⟩ :=
      ih (hatSet K u V) (hatSet_finite hV) C₀ hhat (hatQ K u X)
    -- lift the new members
    have hlift : ∀ s : Seq (UQuot K E u), ∃ L : (Fin (s.1 + 1) → ℕ) → E, hatQ K u L = s.2 :=
      fun s => exists_hatQ_eq_seq s.2
    choose L hL using hlift
    let V' := liftSys V VQ L
    have hhat' : hatSet K u V' = VQ := hatSet_liftSys hL hVQ
    have hz0 : LinearIndepOn K id (zeroVecs V') := by
      rw [zeroVecs_liftSys]; exact linearIndepOn_zeroVecs hC₀
    obtain ⟨C₂, hC₂⟩ := exists_indepOn_of_hatSet (liftSys_finite hV hVQf)
      (hatInj_liftSys hL hinj) (hhat' ▸ hC₁) hz0
    -- un-hat the derived representation
    obtain ⟨Y, hY, hYY'⟩ := exists_hatQ_eq (W := V') (hhat' ▸ hY')
    -- the constant parts
    have hz : ∀ t : Fin n → ℕ, ∃ z : E, C₁.GoodTup t →
        ∀ᶠ β in (u : Filter ℕ), X (Fin.snoc t β) - Y (Fin.snoc t β) = z := by
      intro t
      by_cases ht : C₁.GoodTup t
      · have : hatQ K u X t = hatQ K u Y t := by rw [hXY' t ht, hYY']
        obtain ⟨z, hz⟩ := (hatQ_eq_iff u X Y t).1 this
        exact ⟨z, fun _ => hz⟩
      · exact ⟨0, fun h => absurd h ht⟩
    choose Z hZ using hz
    obtain ⟨C₃, V'', hV'', hV''f, hC₃, Z', hZ', hZZ'⟩ := ih V' (liftSys_finite hV hVQf) C₂ hC₂ Z
    -- the final condition
    let T : Finset ℕ → Set (Fin n → ℕ) := fun τ =>
      {t | C₁.GoodTup t ∧ Finset.univ.image t = τ}
    have hTfin : ∀ τ, (T τ).Finite := by
      intro τ
      refine (Set.Finite.pi (t := fun _ => (τ : Set ℕ)) fun _ => τ.finite_toSet).subset ?_
      rintro t ⟨-, ht⟩ j -
      rw [← ht]
      exact Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    let B : Cond u := ⟨fun τ => {β | ∀ t ∈ T τ, X (Fin.snoc t β) - Y (Fin.snoc t β) = Z t},
      fun τ => (hTfin τ).eventually_all.2 fun t ht => hZ t ht.1⟩
    refine ⟨C₁ ⊓ C₃ ⊓ B, V'', Set.subset_union_left.trans hV'', hV''f,
      fun σ hσ => hC₃ σ (hσ.of_inf_left.of_inf_right), ?_⟩
    refine ⟨Y + fun α => Z' (Fin.init α),
      Submodule.add_mem _ (Submodule.span_mono (simpleDerived_mono hV'' _) hY)
        (comp_init_mem_span hZ'), fun α hα => ?_⟩
    have hinit := hα.init
    have h1 : C₁.GoodTup (Fin.init α) := ⟨hinit.1, hinit.2.of_inf_left.of_inf_left⟩
    have h3 : C₃.GoodTup (Fin.init α) := ⟨hinit.1, hinit.2.of_inf_left.of_inf_right⟩
    have hlast := hα.last_mem
    have hB : α (Fin.last n) ∈ B (Finset.univ.image (Fin.init α)) := hlast.2
    have := hB (Fin.init α) ⟨h1, rfl⟩
    rw [Fin.snoc_init_self] at this
    rw [Pi.add_apply, ← hZZ' _ h3, ← this]
    abel

/-- **Kunen's normal form theorem** (condition form, Theorem 3.4). Over a finite field, every
`n`-ary sequence is derived, on some condition, from a finite system independent on it. -/
theorem exists_normalForm (hu : (u : Filter ℕ) ≤ cofinite) {E : Type v} [AddCommGroup E]
    [Module K E] {n : ℕ} (X : (Fin n → ℕ) → E) :
    ∃ (C : Cond u) (W : Set (Seq E)), W.Finite ∧ C.IndepOn K W ∧ C.DerivedOn K W X := by
  have h0 : (⟨fun _ => Set.univ, fun _ => Filter.univ_mem⟩ : Cond u).IndepOn K
      (∅ : Set (Seq E)) := by
    intro σ _
    have : IsEmpty (FamIdx (∅ : Set (Seq E)) (σ : Set ℕ)) := ⟨fun p => p.property.1⟩
    exact linearIndependent_empty_type
  obtain ⟨C, W, -, hW, hC, hX⟩ := exists_normalForm_aux hu n ∅ Set.finite_empty _ h0 X
  exact ⟨C, W, hW, hC, hX⟩

end TopologyByExample.Bohr.NormalForm
