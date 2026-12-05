import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_5.I1_5_11
import Engelking.Ch1.S1_5.I1_5_14
import Engelking.Ch6.S6_2.I6_2_2
open Set Topology
namespace Engelking

universe u

/-- The pointwise maximum of two continuous maps into `I` has zero set equal to the intersection
of the two zero sets. -/
private lemma exists_max_zero_iff {X : Type u} [TopologicalSpace X] {f g : X → unitInterval}
    (hf : Continuous f) (hg : Continuous g) :
    ∃ h : X → unitInterval, Continuous h ∧ ∀ x, h x = 0 ↔ f x = 0 ∧ g x = 0 := by
  refine ⟨fun x => ⟨max (f x : ℝ) (g x), ⟨le_max_of_le_left (f x).2.1, max_le (f x).2.2 (g x).2.2⟩⟩,
    Continuous.subtype_mk ((continuous_subtype_val.comp hf).max
      (continuous_subtype_val.comp hg)) _, fun x => ?_⟩
  have ha : (0 : ℝ) ≤ f x := (f x).2.1
  have hb : (0 : ℝ) ≤ g x := (g x).2.1
  constructor
  · intro h
    have h' : max (f x : ℝ) (g x) = 0 := by simpa using congrArg Subtype.val h
    have h1 : (f x : ℝ) = 0 := le_antisymm (h' ▸ le_max_left _ _) ha
    have h2 : (g x : ℝ) = 0 := le_antisymm (h' ▸ le_max_right _ _) hb
    exact ⟨Subtype.ext (by simpa using h1), Subtype.ext (by simpa using h2)⟩
  · rintro ⟨h1, h2⟩
    have h1' : (f x : ℝ) = 0 := by simpa using congrArg Subtype.val h1
    have h2' : (g x : ℝ) = 0 := by simpa using congrArg Subtype.val h2
    exact Subtype.ext (by simp [h1', h2'])

/-- A finite intersection of functionally closed sets is functionally closed. -/
private lemma isFunctionallyClosed_inter {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  obtain ⟨h, hh, hh0⟩ := exists_max_zero_iff hf hg
  refine ⟨h, hh, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff, hh0]

/-- A finite union of functionally open sets is functionally open. -/
private lemma isFunctionallyOpen_union {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (A ∪ B) := by
  obtain ⟨f, hf, hfA⟩ : IsFunctionallyClosed Aᶜ := hA
  obtain ⟨g, hg, hgB⟩ : IsFunctionallyClosed Bᶜ := hB
  obtain ⟨h, hh, hh0⟩ := exists_max_zero_iff hf hg
  refine ⟨h, hh, ?_⟩
  ext x
  have ha := Set.ext_iff.1 hfA x
  have hb := Set.ext_iff.1 hgB x
  simp only [mem_compl_iff, mem_union, mem_preimage, mem_singleton_iff] at ha hb ⊢
  rw [hh0, ← ha, ← hb]
  tauto

/-- A clopen set is functionally closed: it is the zero set of the indicator of its complement. -/
private lemma isFunctionallyClosed_of_isClopen {X : Type u} [TopologicalSpace X] {W : Set X}
    (hW : IsClopen W) : IsFunctionallyClosed W := by
  refine ⟨Wᶜ.indicator (fun _ => (1 : unitInterval)), hW.compl.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ W <;> simp [hx]

/-- Abstract form of the argument: `Op` is the class of the (functionally) open sets of the
covers, `Cl` the class of closed-type sets that can be separated by clopen sets. The induction
merges the last two members of the cover and splits the merged set by a clopen set. -/
private lemma exists_clopen_refinement_nat {X : Type u} [TopologicalSpace X] (Op Cl : Set X → Prop)
    (hUnion : ∀ A B : Set X, Op A → Op B → Op (A ∪ B))
    (hClCompl : ∀ A : Set X, Op A → Cl Aᶜ)
    (hClClopen : ∀ W : Set X, IsClopen W → Cl W)
    (hClInter : ∀ A B : Set X, Cl A → Cl B → Cl (A ∩ B))
    (hSep : ∀ A B : Set X, Cl A → Cl B → A ∩ B = ∅ →
      ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ C ⊆ Bᶜ) :
    ∀ k : ℕ, ∀ U : ℕ → Set X, (∀ i < k, Op (U i)) → (∀ x : X, ∃ i < k, x ∈ U i) →
      ∃ V : ℕ → Set X, (∀ x : X, ∃ i < k, x ∈ V i) ∧ (∀ i < k, IsClopen (V i)) ∧
        (∀ i < k, V i ⊆ U i) ∧ ∀ i j : ℕ, i < k → j < k → i ≠ j → V i ∩ V j = ∅ := by
  have main : ∀ n : ℕ, ∀ U : ℕ → Set X, (∀ i < n + 1, Op (U i)) →
      (∀ x : X, ∃ i < n + 1, x ∈ U i) →
      ∃ V : ℕ → Set X, (∀ x : X, ∃ i < n + 1, x ∈ V i) ∧ (∀ i < n + 1, IsClopen (V i)) ∧
        (∀ i < n + 1, V i ⊆ U i) ∧ ∀ i j : ℕ, i < n + 1 → j < n + 1 → i ≠ j → V i ∩ V j = ∅ := by
    intro n
    induction n with
    | zero =>
      intro U _ hcov
      refine ⟨fun _ => univ, fun x => ⟨0, by norm_num, mem_univ x⟩, fun _ _ => isClopen_univ, ?_, ?_⟩
      · intro i hi x _
        obtain ⟨j, hj, hxj⟩ := hcov x
        have hi0 : i = 0 := by omega
        have hj0 : j = 0 := by omega
        subst hi0
        rw [hj0] at hxj
        exact hxj
      · intro i j hi hj hij
        exact absurd (by omega : i = j) hij
    | succ n ih =>
      intro U hOp hcov
      have hOp' : ∀ i < n + 1, Op (if i = n then U n ∪ U (n + 1) else U i) := by
        intro i hi
        by_cases h : i = n
        · simp only [h, ↓reduceIte]
          exact hUnion _ _ (hOp n (by omega)) (hOp (n + 1) (by omega))
        · simp only [h, ↓reduceIte]
          exact hOp i (by omega)
      have hcov' : ∀ x : X, ∃ i < n + 1, x ∈ (if i = n then U n ∪ U (n + 1) else U i) := by
        intro x
        obtain ⟨i, hi, hxi⟩ := hcov x
        by_cases h1 : i < n
        · exact ⟨i, by omega, by simp only [show i ≠ n by omega, ↓reduceIte]; exact hxi⟩
        · refine ⟨n, by omega, ?_⟩
          simp only [↓reduceIte]
          rcases (show i = n ∨ i = n + 1 by omega) with h | h
          · exact Or.inl (h ▸ hxi)
          · exact Or.inr (h ▸ hxi)
      obtain ⟨W, hWcov, hWclopen, hWsub, hWdisj⟩ :=
        ih (fun i => if i = n then U n ∪ U (n + 1) else U i) hOp' hcov'
      have hWpair : ∀ a b : ℕ, a < n + 1 → b < n + 1 → a ≠ b → ∀ y : X, y ∈ W a → y ∈ W b →
          False := fun a b ha hb hab y h1 h2 =>
        (Set.eq_empty_iff_forall_notMem.1 (hWdisj a b ha hb hab)) y ⟨h1, h2⟩
      have hWn : W n ⊆ U n ∪ U (n + 1) := by
        have h : W n ⊆ (if n = n then U n ∪ U (n + 1) else U n) := hWsub n (by omega)
        simpa using h
      obtain ⟨C, hCclopen, hD1C, hCD2⟩ :=
        hSep (W n ∩ (U n)ᶜ) (W n ∩ (U (n + 1))ᶜ)
          (hClInter _ _ (hClClopen _ (hWclopen n (by omega))) (hClCompl _ (hOp n (by omega))))
          (hClInter _ _ (hClClopen _ (hWclopen n (by omega))) (hClCompl _ (hOp (n + 1) (by omega))))
          (Set.eq_empty_iff_forall_notMem.2 fun x hx =>
            (hWn hx.1.1).elim hx.1.2 hx.2.2)
      refine ⟨fun i => if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C, ?_, ?_, ?_, ?_⟩
      · intro x
        obtain ⟨j, hj, hxj⟩ := hWcov x
        by_cases h1 : j < n
        · refine ⟨j, by omega, ?_⟩
          show x ∈ (if j < n then W j else if j = n then W n ∩ Cᶜ else W n ∩ C)
          simp only [h1, ↓reduceIte]
          exact hxj
        · have hjn : j = n := by omega
          rw [hjn] at hxj
          by_cases hC : x ∈ C
          · refine ⟨n + 1, by omega, ?_⟩
            show x ∈ (if n + 1 < n then W (n + 1) else if n + 1 = n then W n ∩ Cᶜ else W n ∩ C)
            simp only [show ¬ (n + 1 < n) by omega, show n + 1 ≠ n by omega, ↓reduceIte]
            exact ⟨hxj, hC⟩
          · refine ⟨n, by omega, ?_⟩
            show x ∈ (if n < n then W n else if n = n then W n ∩ Cᶜ else W n ∩ C)
            simp only [lt_irrefl, ↓reduceIte]
            exact ⟨hxj, hC⟩
      · intro i hi
        show IsClopen (if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C)
        split_ifs
        · exact hWclopen i (by omega)
        · exact (hWclopen n (by omega)).inter hCclopen.compl
        · exact (hWclopen n (by omega)).inter hCclopen
      · intro i hi
        show (if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C) ⊆ U i
        split_ifs with h1 h2
        · have h : W i ⊆ (if i = n then U n ∪ U (n + 1) else U i) := hWsub i (by omega)
          simp only [show i ≠ n by omega, ↓reduceIte] at h
          exact h
        · rw [h2]
          intro x hx
          by_contra hxn
          exact hx.2 (hD1C ⟨hx.1, hxn⟩)
        · have h2' : i = n + 1 := by omega
          rw [h2']
          intro x hx
          by_contra hxn
          exact hCD2 hx.2 ⟨hx.1, hxn⟩
      · intro i j hi hj hij
        refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
        obtain ⟨hx1, hx2⟩ := hx
        change x ∈ (if i < n then W i else if i = n then W n ∩ Cᶜ else W n ∩ C) at hx1
        change x ∈ (if j < n then W j else if j = n then W n ∩ Cᶜ else W n ∩ C) at hx2
        split_ifs at hx1 <;> split_ifs at hx2
        all_goals first
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1 hx2
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1.1 hx2
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1 hx2.1
          | exact hWpair _ _ (by omega) (by omega) (by omega) x hx1.1 hx2.1
          | exact hx1.2 hx2.2
          | exact hx2.2 hx1.2
  intro k
  cases k with
  | zero =>
    intro U _ hcov
    exact ⟨U, hcov, fun i hi => absurd hi (Nat.not_lt_zero _),
      fun i hi => absurd hi (Nat.not_lt_zero _), fun i _ hi => absurd hi (Nat.not_lt_zero _)⟩
  | succ n => exact main n

/-- Engelking 6.2.3, the version for functionally open covers. If every pair of completely separated
subsets of a topological space `X` is separated by a clopen set, then every finite cover of `X` by
functionally open sets `U_1, …, U_k` has a finite open cover `V_1, …, V_k` with `V_i ⊆ U_i` and
pairwise disjoint members. -/
theorem exists_disjoint_open_cover_refining_of_isFunctionallyOpenCover {X : Type u} [TopologicalSpace X]
    (hX : ∀ A B : Set X, CompletelySeparated A B → ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ)
    (k : ℕ) (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ V : Fin k → Set X, IsOpenCover V ∧ (∀ i, V i ⊆ U i) ∧
      ∀ i j : Fin k, i ≠ j → V i ∩ V j = ∅ := by
  obtain ⟨hUcov, hUfo⟩ := hU
  obtain ⟨V', hcov', hcl', hsub', hdisj'⟩ :=
    exists_clopen_refinement_nat (IsFunctionallyOpen : Set X → Prop)
      (IsFunctionallyClosed : Set X → Prop)
      (fun A B hA hB => isFunctionallyOpen_union hA hB)
      (fun _ h => h)
      (fun _ h => isFunctionallyClosed_of_isClopen h)
      (fun _ _ h1 h2 => isFunctionallyClosed_inter h1 h2)
      (fun A B hA hB hAB => hX A B (completelySeparated_of_isFunctionallyClosed_disjoint hA hB hAB))
      k (fun i => if h : i < k then U ⟨i, h⟩ else ∅)
      (fun i hi => by simpa [hi] using hUfo ⟨i, hi⟩)
      (fun x => by
        obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hUcov x
        exact ⟨s, s.2, by simpa [s.2] using hs⟩)
  refine ⟨fun i : Fin k => V' i.1, ⟨isCover_iff_forall_exists.2 fun x => ?_, fun i => (hcl' i.1 i.2).isOpen⟩,
    fun i => ?_, fun i j hij => hdisj' i.1 j.1 i.2 j.2 (fun h => hij (Fin.ext h))⟩
  · obtain ⟨i, hi, hx⟩ := hcov' x
    exact ⟨⟨i, hi⟩, hx⟩
  · have h := hsub' i.1 i.2
    simpa [i.2] using h

/-- Engelking 6.2.3, the version for open covers of normal spaces. If `X` is a normal space in which
every pair of completely separated subsets is separated by a clopen set, then every finite open cover
`U_1, …, U_k` of `X` has a finite open cover `V_1, …, V_k` with `V_i ⊆ U_i` and pairwise disjoint
members. -/
theorem exists_disjoint_open_cover_refining_of_normal_isOpenCover {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X)
    (hX : ∀ A B : Set X, CompletelySeparated A B → ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ)
    (k : ℕ) (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ V : Fin k → Set X, IsOpenCover V ∧ (∀ i, V i ⊆ U i) ∧
      ∀ i j : Fin k, i ≠ j → V i ∩ V j = ∅ := by
  obtain ⟨hUcov, hUo⟩ := hU
  obtain ⟨V', hcov', hcl', hsub', hdisj'⟩ :=
    exists_clopen_refinement_nat (IsOpen : Set X → Prop) (IsClosed : Set X → Prop)
      (fun A B hA hB => hA.union hB)
      (fun A hA => hA.isClosed_compl)
      (fun W hW => hW.isClosed)
      (fun A B hA hB => hA.inter hB)
      (fun A B hA hB hAB => hX A B (exists_separates_of_isNormalSpace X hN A B hA hB hAB))
      k (fun i => if h : i < k then U ⟨i, h⟩ else ∅)
      (fun i hi => by simpa [hi] using hUo ⟨i, hi⟩)
      (fun x => by
        obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hUcov x
        exact ⟨s, s.2, by simpa [s.2] using hs⟩)
  refine ⟨fun i : Fin k => V' i.1, ⟨isCover_iff_forall_exists.2 fun x => ?_, fun i => (hcl' i.1 i.2).isOpen⟩,
    fun i => ?_, fun i j hij => hdisj' i.1 j.1 i.2 j.2 (fun h => hij (Fin.ext h))⟩
  · obtain ⟨i, hi, hx⟩ := hcov' x
    exact ⟨⟨i, hi⟩, hx⟩
  · have h := hsub' i.1 i.2
    simpa [i.2] using h

end Engelking
