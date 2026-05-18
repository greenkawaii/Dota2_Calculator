"""Fonctions utilitaires de calcul (EHP, dégâts, etc.) — à implémenter."""

def effective_health(hp, armor):
    """Retourne l'EHP simple basé sur hp et armor (approximation)."""
    try:
        return hp * (1 + 0.06 * armor)
    except Exception:
        return None
