/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.ramsey_ultrafilter_existence: Ramsey ultrafilters under the Continuum Hypothesis

This item states that Ramsey ultrafilters exist under the Continuum Hypothesis. The Lean statement assumes
`Halbeisen.CH` (the form `ℵ₁ = 𝔠`) and concludes that some ultrafilter on `ℕ` is a Ramsey ultrafilter in the
general sense of Chapter 1, `Halbeisen.IsRamseyUltrafilterGeneral`: it is free, and for every number `n` and every
finite colouring of the `n`-element subsets of `ℕ` some member of the ultrafilter is homogeneous. The
Chapter 11 notion, which uses two colours of pairs, is related to it by the glossary bridge
`Halbeisen.isRamseyUltrafilter_of_general`; the item sits in Chapter 1 and so uses the general notion.

The second clause of the item, that the axioms of Set Theory alone do not prove the existence of Ramsey
ultrafilters, is a statement about provability (an independence result), so it is not formalized here.

The proof follows the usual construction under the Continuum Hypothesis. First, Ramsey's theorem for infinite
sets is proved for `n`-element subsets and finitely many colours by a diagonal argument on `n`. Under the
Continuum Hypothesis the colourings can be listed along the ordinals below `ω₁`. Going along this list, each
task picks an infinite homogeneous subset of the set chosen so far. At limit stages, a countable chain of
infinite sets, decreasing modulo finite sets, is replaced by an infinite pseudo-intersection, which exists by
a diagonal argument. The sets so obtained, with the cofinite sets, have the finite intersection property, and
any ultrafilter extending their filter is a free ultrafilter containing a homogeneous set for every task. The
item only points to the Chapter 11 argument, so nothing else is stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The successor step of Ramsey's theorem for infinite sets: a diagonal construction. -/
private lemma ramsey_nat_succ (r n : ℕ)
    (ih : ∀ (A : Set ℕ), A.Infinite → ∀ π : Finset ℕ → Fin r, ∃ H ⊆ A, H.Infinite ∧ IsHomogeneous π n H)
    (A : Set ℕ) (hA : A.Infinite) (π : Finset ℕ → Fin r) :
    ∃ H ⊆ A, H.Infinite ∧ IsHomogeneous π (n + 1) H := by
  have hstep : ∀ B : Set ℕ, ∃ C : Set ℕ, ∃ c : Fin r, B.Infinite →
      C ⊆ B ∧ C.Infinite ∧ sInf B ∉ C ∧
        ∀ s : Finset ℕ, (s : Set ℕ) ⊆ C → s.card = n → π (insert (sInf B) s) = c := by
    intro B
    by_cases hB : B.Infinite
    · have hB' : (B \ {sInf B}).Infinite := hB.sdiff (Set.finite_singleton _)
      obtain ⟨H, hHB, hHinf, c, hc⟩ := ih (B \ {sInf B}) hB' (fun s => π (insert (sInf B) s))
      refine ⟨H, c, fun _ => ⟨fun x hx => (hHB hx).1, hHinf, fun h => (hHB h).2 rfl, ?_⟩⟩
      intro s hs hcard
      exact hc s ⟨hs, hcard⟩
    · exact ⟨B, π ∅, fun h => absurd h hB⟩
  choose C c hC using hstep
  let seq : ℕ → Set ℕ := fun k => Nat.rec (motive := fun _ => Set ℕ) A (fun _ B => C B) k
  have hseq_succ : ∀ k, seq (k + 1) = C (seq k) := fun k => rfl
  have hseq_inf : ∀ k, (seq k).Infinite := by
    intro k
    induction k with
    | zero => exact hA
    | succ k ihk => rw [hseq_succ]; exact (hC (seq k) ihk).2.1
  have hseq_sub : ∀ k, seq (k + 1) ⊆ seq k := fun k => by
    rw [hseq_succ]; exact (hC (seq k) (hseq_inf k)).1
  have hseq_nin : ∀ k, sInf (seq k) ∉ seq (k + 1) := fun k => by
    rw [hseq_succ]; exact (hC (seq k) (hseq_inf k)).2.2.1
  have hanti : Antitone seq := antitone_nat_of_succ_le (fun k => hseq_sub k)
  have hmem : ∀ k, sInf (seq k) ∈ seq k := fun k => Nat.sInf_mem (hseq_inf k).nonempty
  have hlt : ∀ k, sInf (seq k) < sInf (seq (k + 1)) := by
    intro k
    have h1 : sInf (seq k) ≤ sInf (seq (k + 1)) := Nat.sInf_le (hanti (Nat.le_succ k) (hmem (k + 1)))
    refine lt_of_le_of_ne h1 ?_
    intro heq
    exact hseq_nin k (by rw [heq]; exact hmem (k + 1))
  have hstrict : StrictMono (fun k => sInf (seq k)) := strictMono_nat_of_lt_succ hlt
  obtain ⟨c0, hc0⟩ := Finite.exists_infinite_fiber (fun k => c (seq k))
  have hKinf : ((fun k => c (seq k)) ⁻¹' {c0}).Infinite := Set.infinite_coe_iff.1 hc0
  refine ⟨(fun k => sInf (seq k)) '' ((fun k => c (seq k)) ⁻¹' {c0}), ?_, ?_, ?_⟩
  · rintro _ ⟨k, -, rfl⟩
    exact hanti (Nat.zero_le k) (hmem k)
  · exact (Set.infinite_image_iff hstrict.injective.injOn).2 hKinf
  refine ⟨c0, fun x hx => ?_⟩
  obtain ⟨hxH, hxc⟩ : (x : Set ℕ) ⊆ (fun k => sInf (seq k)) '' ((fun k => c (seq k)) ⁻¹' {c0}) ∧
      x.card = n + 1 := hx
  have hxne : x.Nonempty := by
    rw [← Finset.card_pos, hxc]
    omega
  obtain ⟨m, hmx, hmin⟩ : ∃ m ∈ x, ∀ y ∈ x, m ≤ y :=
    ⟨x.min' hxne, Finset.min'_mem _ _, fun y hy => Finset.min'_le _ _ hy⟩
  obtain ⟨k, hkK, hkm⟩ := hxH (Finset.mem_coe.2 hmx)
  have hkm' : sInf (seq k) = m := hkm
  have hkc : c (seq k) = c0 := Set.mem_singleton_iff.1 hkK
  have hs_card : (x.erase m).card = n := by
    rw [Finset.card_erase_of_mem hmx, hxc]
    rfl
  have hs_sub : ((x.erase m : Finset ℕ) : Set ℕ) ⊆ seq (k + 1) := by
    intro y hy
    have hyx : y ∈ x := Finset.mem_of_mem_erase (Finset.mem_coe.1 hy)
    have hyne : y ≠ m := Finset.ne_of_mem_erase (Finset.mem_coe.1 hy)
    obtain ⟨j, hjK, hjy⟩ := hxH (Finset.mem_coe.2 hyx)
    have hjy' : sInf (seq j) = y := hjy
    have h1 : sInf (seq k) < sInf (seq j) := by
      rw [hkm', hjy']
      exact lt_of_le_of_ne (hmin y hyx) (Ne.symm hyne)
    have hkj : k < j := hstrict.lt_iff_lt.1 h1
    have h2 := hanti (Nat.succ_le_of_lt hkj) (hmem j)
    rw [hjy'] at h2
    exact h2
  have key := (hC (seq k) (hseq_inf k)).2.2.2 (x.erase m) hs_sub hs_card
  have hxeq : insert m (x.erase m) = x := Finset.insert_erase hmx
  calc π x = π (insert m (x.erase m)) := by rw [hxeq]
    _ = π (insert (sInf (seq k)) (x.erase m)) := by rw [hkm']
    _ = c (seq k) := key
    _ = c0 := hkc

/-! ### Almost inclusion and countable chains -/

/-- Almost inclusion of sets of natural numbers: the difference is finite. -/
private def aSub (x y : Set ℕ) : Prop := (x \ y).Finite

private lemma aSub_trans {x y z : Set ℕ} (h1 : aSub x y) (h2 : aSub y z) : aSub x z := by
  unfold aSub at *
  refine Set.Finite.subset (Set.Finite.union h1 h2) ?_
  intro a ha
  by_cases hay : a ∈ y
  · exact Or.inr ⟨hay, ha.2⟩
  · exact Or.inl ⟨ha.1, hay⟩

private lemma aSub_of_subset {x y : Set ℕ} (h : x ⊆ y) : aSub x y := by
  unfold aSub
  rw [Set.sdiff_eq_empty.2 h]
  exact Set.finite_empty

/-- Finite subfamilies of a chain of infinite sets (under almost inclusion) have an almost-included
infinite member below their intersection. -/
private lemma exists_aSub_inter {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, aSub x y ∨ aSub y x) (G : Finset (Set ℕ)) :
    (G : Set (Set ℕ)) ⊆ R → ∃ z : Set ℕ, (z = univ ∨ z ∈ R) ∧ z.Infinite ∧ aSub z (⋂ x ∈ G, x) := by
  induction G using Finset.induction_on with
  | empty =>
    intro _
    exact ⟨univ, Or.inl rfl, Set.infinite_univ, by unfold aSub; simp⟩
  | @insert a G haG ih =>
    intro hG
    have hG' : (G : Set (Set ℕ)) ⊆ R := fun x hx => hG (by simp [hx])
    obtain ⟨z, hz, hzi, hzG⟩ := ih hG'
    have ha : a ∈ R := hG (by simp)
    have hainf : a.Infinite := hinf a ha
    rw [Finset.set_biInter_insert]
    rcases hz with rfl | hzR
    · refine ⟨a, Or.inr ha, hainf, ?_⟩
      unfold aSub at *
      refine Set.Finite.subset hzG ?_
      intro n hn
      exact ⟨mem_univ _, fun hI => hn.2 ⟨hn.1, hI⟩⟩
    · rcases hchain a ha z hzR with h | h
      · refine ⟨a, Or.inr ha, hainf, ?_⟩
        unfold aSub at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hnz : n ∈ z
        · exact Or.inr ⟨hnz, fun hI => hn.2 ⟨hn.1, hI⟩⟩
        · exact Or.inl ⟨hn.1, hnz⟩
      · refine ⟨z, Or.inr hzR, hzi, ?_⟩
        unfold aSub at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hna : n ∈ a
        · exact Or.inr ⟨hn.1, fun hI => hn.2 ⟨hna, hI⟩⟩
        · exact Or.inl ⟨hn.1, hna⟩

/-- A finite intersection of members of a chain of infinite sets is infinite. -/
private lemma inter_infinite {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, aSub x y ∨ aSub y x) (G : Finset (Set ℕ))
    (hG : (G : Set (Set ℕ)) ⊆ R) : (⋂ x ∈ G, x).Infinite := by
  obtain ⟨z, -, hzi, hzG⟩ := exists_aSub_inter hinf hchain G hG
  by_contra hfin
  have hIf : (⋂ x ∈ G, x).Finite := Set.not_infinite.1 hfin
  apply hzi
  refine Set.Finite.subset (Set.Finite.union hzG hIf) ?_
  intro n hn
  by_cases h : n ∈ ⋂ x ∈ G, x
  · exact Or.inr h
  · exact Or.inl ⟨hn, h⟩

/-- A countable chain of infinite sets (under almost inclusion) has an infinite pseudo-intersection. -/
private lemma exists_pseudo_of_countable {R : Set (Set ℕ)} (hC : R.Countable)
    (hinf : ∀ x ∈ R, x.Infinite) (hchain : ∀ x ∈ R, ∀ y ∈ R, aSub x y ∨ aSub y x) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ R, aSub y x := by
  rcases R.eq_empty_or_nonempty with hR | hR
  · exact ⟨univ, Set.infinite_univ, by simp [hR]⟩
  obtain ⟨f, hf⟩ := hC.exists_eq_range hR
  have hmemR : ∀ i, f i ∈ R := fun i => by rw [hf]; exact ⟨i, rfl⟩
  have hDinf : ∀ k, (⋂ x ∈ (Finset.range (k + 1)).image f, x).Infinite := by
    intro k
    apply inter_infinite hinf hchain
    intro x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
    exact hmemR i
  choose e heD hek using fun k => (hDinf k).exists_gt k
  refine ⟨Set.range e, Set.infinite_of_not_bddAbove ?_, ?_⟩
  · rintro ⟨M, hM⟩
    have h1 : e (M + 1) ≤ M := hM (Set.mem_range_self (M + 1))
    have h2 := hek (M + 1)
    omega
  · rw [hf]
    rintro _ ⟨i, rfl⟩
    apply Set.Finite.subset ((Set.finite_Iio i).image e)
    rintro z ⟨⟨k, rfl⟩, hzf⟩
    by_cases hki : i ≤ k
    · exfalso
      apply hzf
      have hmem : f i ∈ (Finset.range (k + 1)).image f :=
        Finset.mem_image.2 ⟨i, Finset.mem_range.2 (by omega), rfl⟩
      exact Set.mem_iInter₂.1 (heD k) (f i) hmem
    · exact ⟨k, Set.mem_Iio.2 (by omega), rfl⟩

/-- Ramsey's theorem for infinite sets, with `n`-element subsets and finitely many colours. -/
private lemma ramsey_nat (r n : ℕ) : ∀ (A : Set ℕ), A.Infinite → ∀ π : Finset ℕ → Fin r,
    ∃ H ⊆ A, H.Infinite ∧ IsHomogeneous π n H := by
  induction n with
  | zero =>
    intro A hA π
    refine ⟨A, subset_refl A, hA, π ∅, fun x hx => ?_⟩
    rw [Finset.card_eq_zero.1 hx.2]
  | succ n ih => exact fun A hA π => ramsey_nat_succ r n ih A hA π

/-! ### The enumeration under CH -/

/-- The ordinal `ω₁`, the length of the recursion under the continuum hypothesis. -/
private noncomputable abbrev omegaOne : Ordinal.{0} := (Cardinal.aleph.{0} 1).ord

private lemma countable_Iio_of_lt {α : Ordinal.{0}} (h : α < omegaOne) : (Set.Iio α).Countable := by
  have hα : α.card ≤ Cardinal.aleph0 := by
    have h1 : α.card < Cardinal.aleph.{0} 1 := Cardinal.lt_ord.1 h
    rw [← Cardinal.succ_aleph0] at h1
    exact Order.lt_succ_iff.1 h1
  have h2 : Cardinal.mk (Set.Iio α) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    calc Cardinal.lift.{1} α.card ≤ Cardinal.lift.{1} Cardinal.aleph0 := Cardinal.lift_le.2 hα
      _ = Cardinal.aleph0 := Cardinal.lift_aleph0
  exact Cardinal.le_aleph0_iff_set_countable.1 h2

/-- A task of the recursion: a number `n`, a number `r`, and a colouring of the `n`-element sets with `r`
colours. -/
private abbrev Task := Σ p : ℕ × ℕ, (Finset ℕ → Fin p.2)

open Classical in
/-- A chosen infinite homogeneous subset of `S` for the task `t`, when `S` is infinite. -/
private noncomputable def homogSel (S : Set ℕ) (t : Task) : Set ℕ :=
  if h : S.Infinite then Classical.choose (ramsey_nat t.1.2 t.1.1 S h t.2) else S

private lemma homogSel_spec {S : Set ℕ} (hS : S.Infinite) (t : Task) :
    homogSel S t ⊆ S ∧ (homogSel S t).Infinite ∧ IsHomogeneous t.2 t.1.1 (homogSel S t) := by
  unfold homogSel
  simp only [hS, ↓reduceDIte]
  exact Classical.choose_spec (ramsey_nat t.1.2 t.1.1 S hS t.2)

open Classical in
/-- A chosen infinite pseudo-intersection of a family, when one exists. -/
private noncomputable def pseudoSel (F : Set (Set ℕ)) : Set ℕ :=
  if h : ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ F, aSub y x then Classical.choose h else univ

private lemma pseudoSel_spec {F : Set (Set ℕ)} (h : ∃ y : Set ℕ, y.Infinite ∧ ∀ x ∈ F, aSub y x) :
    (pseudoSel F).Infinite ∧ ∀ x ∈ F, aSub (pseudoSel F) x := by
  unfold pseudoSel
  simp only [h, ↓reduceDIte]
  exact Classical.choose_spec h

open Classical in
/-- One step of the recursion: at a successor `succ β`, a homogeneous subset of the set at `β` for the task
`τ β`; otherwise a pseudo-intersection of the sets at the smaller ordinals. -/
private noncomputable def seqStep (τ : Ordinal.{0} → Task) (α : Ordinal.{0})
    (prev : (γ : Ordinal.{0}) → γ < α → Set ℕ) : Set ℕ :=
  if h : ∃ β, Order.succ β = α then
    homogSel (prev (Classical.choose h) ((Order.lt_succ (Classical.choose h)).trans_eq (Classical.choose_spec h)))
      (τ (Classical.choose h))
  else pseudoSel (Set.range fun γ : Set.Iio α => prev γ.1 γ.2)

private noncomputable def seqG (τ : Ordinal.{0} → Task) (α : Ordinal.{0}) : Set ℕ :=
  WellFounded.fix (wellFounded_lt) (seqStep τ) α

private lemma seqG_eq (τ : Ordinal.{0} → Task) (α : Ordinal.{0}) :
    seqG τ α = seqStep τ α (fun γ _ => seqG τ γ) := by
  unfold seqG
  exact WellFounded.fix_eq _ _ _

private lemma succ_injective_ord {a b : Ordinal.{0}} (h : Order.succ a = Order.succ b) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have h1 : Order.succ a ≤ b := Order.succ_le_of_lt hab
    rw [h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ b))
  · exact hab
  · have h1 : Order.succ b ≤ a := Order.succ_le_of_lt hab
    rw [← h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ a))

private lemma seqG_succ (τ : Ordinal.{0} → Task) (β : Ordinal.{0}) :
    seqG τ (Order.succ β) = homogSel (seqG τ β) (τ β) := by
  rw [seqG_eq]
  unfold seqStep
  have h : ∃ γ, Order.succ γ = Order.succ β := ⟨β, rfl⟩
  simp only [h, ↓reduceDIte]
  have hc : Classical.choose h = β := succ_injective_ord (Classical.choose_spec h)
  rw [hc]

private lemma seqG_limit (τ : Ordinal.{0} → Task) (α : Ordinal.{0})
    (hα : ¬ ∃ β, Order.succ β = α) :
    seqG τ α = pseudoSel (Set.range fun γ : Set.Iio α => seqG τ γ.1) := by
  rw [seqG_eq]
  unfold seqStep
  simp only [hα, ↓reduceDIte]

/-- The sets of the recursion, for ordinals below `ω₁`, form a decreasing family of infinite sets. -/
private lemma seqG_good (τ : Ordinal.{0} → Task) :
    ∀ α : Ordinal.{0}, α < omegaOne →
      (seqG τ α).Infinite ∧ ∀ γ, γ ≤ α → aSub (seqG τ α) (seqG τ γ) := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro hα
    by_cases hs : ∃ β, Order.succ β = α
    · obtain ⟨β, rfl⟩ := hs
      have hβo : β < omegaOne := (Order.lt_succ β).trans hα
      obtain ⟨hβinf, hβle⟩ := ih β (Order.lt_succ β) hβo
      obtain ⟨hsub, hinf, -⟩ := homogSel_spec hβinf (τ β)
      rw [seqG_succ]
      refine ⟨hinf, fun γ hγ => ?_⟩
      rcases lt_or_eq_of_le hγ with h | h
      · exact aSub_trans (aSub_of_subset hsub) (hβle γ (Order.lt_succ_iff.1 h))
      · subst h
        rw [seqG_succ]
        exact aSub_of_subset (subset_refl _)
    · have hmem : ∀ x ∈ Set.range (fun γ : Set.Iio α => seqG τ γ.1), x.Infinite := by
        rintro x ⟨⟨γ, hγ⟩, rfl⟩
        exact (ih γ hγ (hγ.trans hα)).1
      have hchain : ∀ x ∈ Set.range (fun γ : Set.Iio α => seqG τ γ.1),
          ∀ y ∈ Set.range (fun γ : Set.Iio α => seqG τ γ.1), aSub x y ∨ aSub y x := by
        rintro x ⟨⟨γ, hγ⟩, rfl⟩ y ⟨⟨δ, hδ⟩, rfl⟩
        rcases le_total γ δ with h | h
        · exact Or.inr ((ih δ hδ (hδ.trans hα)).2 γ h)
        · exact Or.inl ((ih γ hγ (hγ.trans hα)).2 δ h)
      have hcount : (Set.range (fun γ : Set.Iio α => seqG τ γ.1)).Countable := by
        have : Countable (Set.Iio α) := (countable_Iio_of_lt hα).to_subtype
        exact Set.countable_range _
      obtain ⟨y, hy⟩ := exists_pseudo_of_countable hcount hmem hchain
      obtain ⟨hinf, hsub⟩ := pseudoSel_spec ⟨y, hy⟩
      have hα' : seqG τ α = pseudoSel (Set.range fun γ : Set.Iio α => seqG τ γ.1) :=
        seqG_limit τ α hs
      refine ⟨by rw [hα']; exact hinf, fun γ hγ => ?_⟩
      rw [hα']
      rcases lt_or_eq_of_le hγ with h | h
      · exact hsub _ ⟨⟨γ, h⟩, rfl⟩
      · rw [h, hα']
        exact aSub_of_subset (subset_refl _)

/-- The cardinality of the tasks is at most the continuum. -/
private lemma task_card_le : Cardinal.mk Task ≤ Cardinal.continuum.{0} := by
  have hinj : Function.Injective
      (fun t : Task => ((fun s => (t.2 s).val), t.1) : Task → (Finset ℕ → ℕ) × (ℕ × ℕ)) := by
    rintro ⟨⟨n, r⟩, π⟩ ⟨⟨n', r'⟩, π'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨hf, rfl, rfl⟩ := h
    have hπ : π = π' := funext fun s => Fin.ext (congrFun hf s)
    subst hπ
    rfl
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  have hA : Cardinal.mk (Finset ℕ → ℕ) = Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk (Finset ℕ → ℕ) = Cardinal.mk ℕ ^ Cardinal.mk (Finset ℕ) :=
      (Cardinal.power_def ℕ (Finset ℕ)).symm
    rw [h1]
    simp [Cardinal.aleph0_power_aleph0]
  rw [Cardinal.mk_prod, hA]
  simp

/-- Under the continuum hypothesis the tasks are enumerated by the ordinals below `ω₁`. -/
private lemma exists_enum (hCH : CH) : ∃ τ : Ordinal.{0} → Task, ∀ t : Task, ∃ α, α < omegaOne ∧ τ α = t := by
  have : Nonempty Task := ⟨⟨(0, 1), fun _ => 0⟩⟩
  have hT : Cardinal.mk Task ≤ Cardinal.aleph.{0} 1 := by
    rw [show Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} from hCH]
    exact task_card_le
  have hI : Cardinal.mk (Set.Iio omegaOne) = Cardinal.lift.{1} (Cardinal.aleph.{0} 1) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
  have hle : Cardinal.lift.{1} (Cardinal.mk Task) ≤ Cardinal.lift.{0} (Cardinal.mk (Set.Iio omegaOne)) := by
    rw [hI]
    simpa using Cardinal.lift_le.2 hT
  obtain ⟨g⟩ := Cardinal.lift_mk_le'.1 hle
  let f : Set.Iio omegaOne → Task := Function.invFun g
  have hf : ∀ t, f (g t) = t := Function.leftInverse_invFun g.injective
  refine ⟨fun α => if h : α < omegaOne then f ⟨α, h⟩ else ⟨(0, 1), fun _ => 0⟩, fun t => ?_⟩
  have hg : (g t).1 < omegaOne := (g t).2
  refine ⟨(g t).1, hg, ?_⟩
  simp only [hg, ↓reduceDIte]
  exact hf t

/-! ### The ultrafilter -/

/-- Given the recursion over an enumeration of all tasks, the filter generated by its sets and the cofinite
sets extends to a free ultrafilter containing a homogeneous set for every task. -/
private lemma exists_ramsey_of_seq (τ : Ordinal.{0} → Task)
    (hsurj : ∀ t : Task, ∃ α, α < omegaOne ∧ τ α = t)
    (hgood : ∀ α : Ordinal.{0}, α < omegaOne →
      (seqG τ α).Infinite ∧ ∀ γ, γ ≤ α → aSub (seqG τ α) (seqG τ γ)) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilterGeneral U := by
  let S : Set (Set ℕ) := {x | ∃ α, α < omegaOne ∧ x = seqG τ α}
  have hSinf : ∀ x ∈ S, x.Infinite := by
    rintro x ⟨α, hα, rfl⟩
    exact (hgood α hα).1
  have hSchain : ∀ x ∈ S, ∀ y ∈ S, aSub x y ∨ aSub y x := by
    rintro x ⟨α, hα, rfl⟩ y ⟨β, hβ, rfl⟩
    rcases le_total α β with h | h
    · exact Or.inr ((hgood β hβ).2 α h)
    · exact Or.inl ((hgood α hα).2 β h)
  have hfin : ∀ t ⊆ S, t.Finite → (⋂₀ t).Infinite := by
    intro t ht htf
    have h := inter_infinite hSinf hSchain htf.toFinset (by simpa using ht)
    convert h using 1
    ext x
    simp
  let F : Filter ℕ := Filter.generate S ⊓ Filter.cofinite
  have hF : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro s hs t ht
    obtain ⟨T, hTS, hTfin, hTs⟩ := Filter.mem_generate_iff.1 hs
    have hsinf : s.Infinite := Set.Infinite.mono hTs (hfin T hTS hTfin)
    have h2 := hsinf.sdiff (Filter.mem_cofinite.1 ht)
    rw [Set.sdiff_compl] at h2
    exact h2.nonempty
  have := hF
  let U : Ultrafilter ℕ := Ultrafilter.of F
  have hUF : ∀ s ∈ F, s ∈ (U : Filter ℕ) := fun s hs => Filter.le_def.1 (Ultrafilter.of_le F) s hs
  have hmemS : ∀ s ∈ S, s ∈ (U : Filter ℕ) := fun s hs =>
    hUF s (Filter.mem_inf_of_left (Filter.mem_generate_of_mem hs))
  refine ⟨U, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · intro x hx
      by_contra hxi
      have hxf : x.Finite := Set.not_infinite.1 hxi
      have h1 : xᶜ ∈ (U : Filter ℕ) :=
        hUF _ (Filter.mem_inf_of_right (Filter.mem_cofinite.2 (by rwa [compl_compl])))
      have h3 := Filter.inter_mem hx h1
      rw [Set.inter_compl_self] at h3
      exact Set.not_nonempty_empty (Filter.nonempty_of_mem h3)
    · intro s hs
      exact hUF s (Filter.mem_inf_of_right (Filter.mem_cofinite.2 hs))
  · intro n r π
    obtain ⟨α, hα, hτ⟩ := hsurj ⟨(n, r), π⟩
    have hlim : Order.IsSuccLimit omegaOne := Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
    have hsucc : Order.succ α < omegaOne := hlim.succ_lt hα
    have hxS : seqG τ (Order.succ α) ∈ S := ⟨Order.succ α, hsucc, rfl⟩
    refine ⟨seqG τ (Order.succ α), hmemS _ hxS, ?_⟩
    rw [seqG_succ, hτ]
    exact (homogSel_spec (hgood α hα).1 ⟨(n, r), π⟩).2.2


/-- Halbeisen 1.S.ramsey_ultrafilter_existence. If the Continuum Hypothesis holds, then there is an
ultrafilter on `ℕ` which is a Ramsey ultrafilter in the general sense of Chapter 1. -/
theorem ramsey_ultrafilter_exists_under_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilterGeneral U := by
  obtain ⟨τ, hτ⟩ := exists_enum hCH
  exact exists_ramsey_of_seq τ hτ (seqG_good τ)

end Halbeisen
