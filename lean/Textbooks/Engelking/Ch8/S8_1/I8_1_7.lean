import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_6
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: `(x, y)` lies in `V(x₁,…,x_k)` iff every `x_i` that equals `x` or `y` forces `x = y`. -/
private lemma mem_seqEntourage_iff {X : Type u} {k : ℕ} (xs : Fin k → X) (x y : X) :
    (x, y) ∈ seqEntourage xs ↔ ∀ i, (y = xs i ∨ x = xs i) → x = y := by
  unfold seqEntourage
  rw [mem_sdiff]
  constructor
  · rintro ⟨-, hnot⟩ i hi
    by_contra hne
    apply hnot
    rw [mem_iUnion]
    refine ⟨i, ?_, hne⟩
    rcases hi with h1 | h1
    · exact Or.inl ⟨mem_univ _, h1⟩
    · exact Or.inr ⟨h1, mem_univ _⟩
  · intro h
    refine ⟨mem_univ _, fun hmem => ?_⟩
    obtain ⟨i, hstar, hnd⟩ := mem_iUnion.1 hmem
    rcases hstar with ⟨-, h1⟩ | ⟨h1, -⟩
    · exact hnd (h i (Or.inl h1))
    · exact hnd (h i (Or.inr h1))

/-- Auxiliary: if every `x_i` occurs among the `z_j`, then `V(z₁,…,z_m) ⊆ V(x₁,…,x_k)`. -/
private lemma seqEntourage_subset_of_forall {X : Type u} {k m : ℕ} {xs : Fin k → X} {zs : Fin m → X}
    (h : ∀ i, ∃ j, zs j = xs i) : seqEntourage zs ⊆ seqEntourage xs := by
  intro p hp
  obtain ⟨x, y⟩ := p
  rw [mem_seqEntourage_iff] at hp ⊢
  intro i hi
  obtain ⟨j, hj⟩ := h i
  rw [← hj] at hi
  exact hp j hi

/-- Engelking 8.1.7. Each set `V(x₁,…,x_k)` built from finitely many points is an entourage of the diagonal. -/
theorem isDiagEntourage_seqEntourage {X : Type u} {k : ℕ} (xs : Fin k → X) :
    IsDiagEntourage (seqEntourage xs) := by
  refine ⟨fun p hp => ?_, ?_⟩
  · obtain ⟨x, y⟩ := p
    have hxy : x = y := hp
    subst hxy
    rw [mem_seqEntourage_iff]
    intro i _
    rfl
  · ext ⟨x, y⟩
    show (y, x) ∈ seqEntourage xs ↔ (x, y) ∈ seqEntourage xs
    rw [mem_seqEntourage_iff, mem_seqEntourage_iff]
    constructor <;> intro h i hi <;> exact (h i hi.symm).symm

/-- Engelking 8.1.7. Composing `V(x₁,…,x_k)` with itself gives back `V(x₁,…,x_k)`, i.e. `2V = V`. -/
theorem seqEntourage_comp_self {X : Type u} {k : ℕ} (xs : Fin k → X) :
    SetRel.comp (seqEntourage xs) (seqEntourage xs) = seqEntourage xs := by
  apply Subset.antisymm
  · rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
    rw [mem_seqEntourage_iff] at hxy hyz ⊢
    intro i hi
    rcases hi with h | h
    · have e : y = z := hyz i (Or.inl h)
      exact (hxy i (Or.inl (e.trans h))).trans e
    · have e : x = y := hxy i (Or.inr h)
      exact e.trans (hyz i (Or.inr (e.symm.trans h)))
  · intro p hp
    obtain ⟨x, z⟩ := p
    exact ⟨x, (isDiagEntourage_seqEntourage xs).1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl), hp⟩

/-- Engelking 8.1.7. For a single point `x`, the pair `(x, y)` with `y ≠ x` is not in `V(x)`. -/
theorem not_mem_seqEntourage_singleton {X : Type u} {x y : X} (hxy : x ≠ y) :
    (x, y) ∉ seqEntourage (fun _ : Fin 1 => x) := by
  intro hmem
  rw [mem_seqEntourage_iff] at hmem
  exact hxy (hmem 0 (Or.inr rfl))

/-- Engelking 8.1.7. For a single point `x`, the ball `B(x, V(x))` about `x` is the singleton `{x}`. -/
theorem ballOf_seqEntourage_singleton {X : Type u} (x : X) :
    ballOf x (seqEntourage (fun _ : Fin 1 => x)) = {x} := by
  ext y
  rw [mem_ballOf, mem_seqEntourage_iff, mem_singleton_iff]
  constructor
  · intro h
    exact (h 0 (Or.inr rfl)).symm
  · intro h
    exact fun _ _ => h.symm

/-- Engelking 8.1.7. The family `𝒰` of entourages of the diagonal that contain some `V(x₁,…,x_k)` is a
subfamily of the family `𝒟_X` of all entourages of the diagonal. -/
theorem seqUniformity_subset_diagEntourages (X : Type u) :
    seqUniformity X ⊆ diagEntourages X := by
  intro V hV
  obtain ⟨hd, -⟩ := hV
  exact hd

/-- Auxiliary: each `V(x₁,…,x_k)` belongs to `𝒰`. -/
private lemma seqEntourage_mem_seqUniformity {X : Type u} {k : ℕ} (xs : Fin k → X) :
    seqEntourage xs ∈ seqUniformity X :=
  ⟨isDiagEntourage_seqEntourage xs, seqEntourage xs, ⟨k, xs, rfl⟩, subset_rfl⟩

/-- Auxiliary: the family of all `V(x₁,…,x_k)` is a base satisfying (BU1)–(BU3). -/
private lemma isBUBase_seqBase (X : Type u) : IsBUBase (seqBase X) := by
  refine ⟨⟨seqEntourage (fun i : Fin 0 => i.elim0), 0, fun i : Fin 0 => i.elim0, rfl⟩, ?_, ?_, ?_, ?_⟩
  · rintro V ⟨k, xs, rfl⟩
    exact isDiagEntourage_seqEntourage xs
  · rintro V₁ ⟨k, xs, rfl⟩ V₂ ⟨m, ys, rfl⟩
    refine ⟨seqEntourage (Fin.append xs ys), ⟨k + m, Fin.append xs ys, rfl⟩, ?_⟩
    exact subset_inter
      (seqEntourage_subset_of_forall fun i => ⟨Fin.castAdd m i, Fin.append_left xs ys i⟩)
      (seqEntourage_subset_of_forall fun i => ⟨Fin.natAdd k i, Fin.append_right xs ys i⟩)
  · rintro V ⟨k, xs, rfl⟩
    exact ⟨seqEntourage xs, ⟨k, xs, rfl⟩, (seqEntourage_comp_self xs).subset⟩
  · apply Subset.antisymm
    · intro p hp
      obtain ⟨a, b⟩ := p
      show a = b
      by_contra hab
      exact not_mem_seqEntourage_singleton hab
        (hp (seqEntourage (fun _ : Fin 1 => a)) ⟨1, fun _ => a, rfl⟩)
    · intro p hp V hV
      obtain ⟨k, xs, rfl⟩ := hV
      exact (isDiagEntourage_seqEntourage xs).1 hp

/-- Engelking 8.1.7. The family `𝒰` of entourages of the diagonal containing some `V(x₁,…,x_k)` is a
uniformity on the set `X`. -/
theorem isUniformity_seqUniformity (X : Type u) : IsUniformity (seqUniformity X) :=
  isUniformity_uniformityOfBase (isBUBase_seqBase X)

/-- Engelking 8.1.7. An entourage `W` of the diagonal belongs to `𝒰` exactly when the complement of `W` is
covered by finitely many sets of the form `(X × {x_i}) ∪ ({x_i} × X)`. -/
theorem mem_seqUniformity_iff_complement_covered (X : Type u) (W : Set (X × X)) (hW : IsDiagEntourage W) :
    W ∈ seqUniformity X ↔
      ∃ (k : ℕ) (xs : Fin k → X),
        (Set.univ \ W) ⊆ ⋃ i : Fin k, ((Set.univ ×ˢ {xs i}) ∪ ({xs i} ×ˢ Set.univ) : Set (X × X)) := by
  constructor
  · intro hWU
    obtain ⟨-, V, ⟨k, xs, rfl⟩, hsub⟩ := hWU
    refine ⟨k, xs, ?_⟩
    rintro p ⟨-, hpW⟩
    by_contra hcon
    apply hpW
    apply hsub
    unfold seqEntourage
    refine ⟨mem_univ _, fun hmem => hcon ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
    exact mem_iUnion.2 ⟨i, hi.1⟩
  · rintro ⟨k, xs, hcov⟩
    refine ⟨hW, seqEntourage xs, ⟨k, xs, rfl⟩, ?_⟩
    intro p hp
    by_contra hpW
    have hpc : p ∈ Set.univ \ W := ⟨mem_univ _, hpW⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hpc)
    have hpΔ : p ∉ (SetRel.id : Set (X × X)) := fun h => hpW (hW.1 h)
    unfold seqEntourage at hp
    exact hp.2 (mem_iUnion.2 ⟨i, hi, hpΔ⟩)

/-- Engelking 8.1.7. The uniformity `𝒰` induces the discrete topology on `X`: every subset of `X` is open
in the topology induced by `𝒰`. -/
theorem isOpen_topOfUniformity_seqUniformity (X : Type u) (hU : IsUniformity (seqUniformity X)) :
    ∀ G : Set X, IsOpen[topOfUniformity (seqUniformity X) hU] G := by
  intro G
  rw [isOpen_topOfUniformity_iff]
  intro x hx
  refine ⟨seqEntourage (fun _ : Fin 1 => x), seqEntourage_mem_seqUniformity _, ?_⟩
  rw [ballOf_seqEntourage_singleton]
  exact singleton_subset_iff.2 hx

/-- Engelking 8.1.7. For an infinite set `X`, the uniformity `𝒰` is different from the discrete
uniformity `𝒟_X`. -/
theorem seqUniformity_ne_discreteUniformity (X : Type u) [Infinite X] :
    seqUniformity X ≠ discreteUniformity X := by
  intro h
  have hid : (SetRel.id : Set (X × X)) ∈ seqUniformity X := by
    rw [h]
    exact isDiagEntourage_id X
  obtain ⟨-, V, ⟨k, xs, rfl⟩, hsub⟩ := hid
  have hinf : (Set.range xs)ᶜ.Infinite := (Set.finite_range xs).infinite_compl
  obtain ⟨a, ha, b, hb, hab⟩ := hinf.nontrivial
  have hmem : (a, b) ∈ seqEntourage xs := by
    rw [mem_seqEntourage_iff]
    intro i hi
    exfalso
    rcases hi with h1 | h1
    · exact hb ⟨i, h1.symm⟩
    · exact ha ⟨i, h1.symm⟩
  exact hab (hsub hmem)

/-- Engelking 8.1.7. The uniformities `𝒰` and `𝒟_X` induce the same topology on `X`, namely the discrete
one; so distinct uniformities can induce the same topology. -/
theorem topOfUniformity_seqUniformity_eq_discreteUniformity (X : Type u)
    (hU : IsUniformity (seqUniformity X)) (hD : IsUniformity (discreteUniformity X)) :
    topOfUniformity (seqUniformity X) hU = topOfUniformity (discreteUniformity X) hD := by
  refine TopologicalSpace.ext_iff.2 fun G => ⟨fun _ => ?_, fun _ => ?_⟩
  · exact discreteUniformity_isOpen_of_subset G
  · exact isOpen_topOfUniformity_seqUniformity X hU G

/-- Auxiliary: `#𝒰_base ≤ #X` for the base `{V(x₁,…,x_k)}`, via the sigma type of finite tuples. -/
private lemma mk_seqBase_le (X : Type u) [Infinite X] :
    Cardinal.mk (seqBase X) ≤ Cardinal.mk X := by
  have hrange : seqBase X = Set.range (fun p : (Σ n : ℕ, Fin n → X) => seqEntourage p.2) := by
    ext V
    constructor
    · rintro ⟨k, xs, rfl⟩
      exact ⟨⟨k, xs⟩, rfl⟩
    · rintro ⟨⟨k, xs⟩, rfl⟩
      exact ⟨k, xs, rfl⟩
  calc Cardinal.mk (seqBase X)
      = Cardinal.mk (Set.range (fun p : (Σ n : ℕ, Fin n → X) => seqEntourage p.2)) := by rw [hrange]
    _ ≤ Cardinal.mk (Σ n : ℕ, Fin n → X) := Cardinal.mk_range_le
    _ = Cardinal.mk (List X) := Cardinal.mk_congr (List.equivSigmaTuple (α := X)).symm
    _ = Cardinal.mk X := Cardinal.mk_list_eq_mk X

/-- Auxiliary: every base of `𝒰` has cardinality at least `#X`, since each base member lies below only
finitely many of the points' singletons-entourages. -/
private lemma card_le_of_isBase (X : Type u) [Infinite X] (B : Set (Set (X × X)))
    (hB : IsBaseForUniformity (seqUniformity X) B) :
    Cardinal.mk X ≤ Cardinal.mk B := by
  have hex : ∀ x : X, ∃ W ∈ B, W ⊆ seqEntourage (fun _ : Fin 1 => x) := fun x =>
    hB.2 _ (seqEntourage_mem_seqUniformity (fun _ : Fin 1 => x))
  choose g hgB hgsub using hex
  have hfin : ∀ W ∈ B, {x : X | g x = W}.Finite := by
    intro W hWB
    have hWU : W ∈ seqUniformity X := hB.1 hWB
    obtain ⟨k, zs, hcov⟩ := (mem_seqUniformity_iff_complement_covered X W hWU.1).1 hWU
    refine (Set.finite_range zs).subset ?_
    intro x hx
    have hx' : g x = W := hx
    by_contra hxr
    obtain ⟨y, hy⟩ := (((Set.finite_range zs).union (Set.finite_singleton x)).infinite_compl).nonempty
    have hy' : y ∉ Set.range zs ∪ {x} := hy
    have hyr : y ∉ Set.range zs := fun h => hy' (Or.inl h)
    have hyx : y ≠ x := fun h => hy' (Or.inr h)
    have hnot : (x, y) ∉ W := by
      intro h
      rw [← hx'] at h
      exact not_mem_seqEntourage_singleton hyx.symm (hgsub x h)
    have hmem : (x, y) ∈ Set.univ \ W := ⟨mem_univ _, hnot⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hmem)
    rcases hi with ⟨-, h1⟩ | ⟨h1, -⟩
    · have h1' : y = zs i := h1
      exact hyr ⟨i, h1'.symm⟩
    · have h1' : x = zs i := h1
      exact hxr ⟨i, h1'.symm⟩
  obtain ⟨f, hf⟩ : ∃ f : X → B, ∀ x, (f x).1 = g x :=
    ⟨fun x => ⟨g x, hgB x⟩, fun x => rfl⟩
  have hfib : ∀ b : B, Cardinal.mk (f ⁻¹' {b}) ≤ Cardinal.aleph0 := by
    intro b
    have hs : f ⁻¹' {b} = {x : X | g x = b.1} := by
      ext x
      constructor
      · intro h
        have h' : f x = b := h
        exact (hf x).symm.trans (congrArg Subtype.val h')
      · intro h
        exact Subtype.ext ((hf x).trans h)
    rw [hs]
    exact Cardinal.mk_le_aleph0_iff.2 (hfin b.1 b.2).countable
  by_cases hBinf : B.Infinite
  · have hℵ : Cardinal.aleph0 ≤ Cardinal.mk B :=
      Cardinal.infinite_iff.1 (Set.infinite_coe_iff.2 hBinf)
    calc Cardinal.mk X ≤ Cardinal.mk B * Cardinal.aleph0 :=
          Cardinal.mk_le_mk_mul_of_mk_preimage_le f hfib
      _ ≤ Cardinal.mk B * Cardinal.mk B := by gcongr
      _ = Cardinal.mk B := Cardinal.mul_eq_self hℵ
  · exfalso
    have hBfin : B.Finite := Set.not_infinite.1 hBinf
    have hU : (⋃ W ∈ B, {x : X | g x = W}).Finite := hBfin.biUnion hfin
    exact Set.infinite_univ (hU.subset (fun x _ => Set.mem_iUnion₂.2 ⟨g x, hgB x, rfl⟩))

/-- Engelking 8.1.7. If `|X| ≥ ℵ₀`, the weight of the uniformity `𝒰` equals the cardinality of `X`. -/
theorem uniformityWeight_seqUniformity (X : Type u) (hX : Cardinal.aleph0 ≤ Cardinal.mk X) :
    uniformityWeight (seqUniformity X) = Cardinal.mk X := by
  have : Infinite X := Cardinal.infinite_iff.2 hX
  have hbase : IsBaseForUniformity (seqUniformity X) (seqBase X) := by
    refine ⟨?_, ?_⟩
    · rintro V ⟨k, xs, rfl⟩
      exact seqEntourage_mem_seqUniformity xs
    · intro V hV
      obtain ⟨-, W, hW, hWV⟩ := hV
      exact ⟨W, hW, hWV⟩
  unfold uniformityWeight
  apply le_antisymm
  · have hmem : Cardinal.mk (seqBase X) ∈
        {κ : Cardinal | ∃ B : Set (Set (X × X)), IsBaseForUniformity (seqUniformity X) B ∧
          κ = Cardinal.mk B} := ⟨seqBase X, hbase, rfl⟩
    exact (csInf_le' hmem).trans (mk_seqBase_le X)
  · apply le_csInf
    · refine ⟨Cardinal.mk (seqBase X), ?_⟩
      exact ⟨seqBase X, hbase, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      exact card_le_of_isBase X B hB

end Engelking
